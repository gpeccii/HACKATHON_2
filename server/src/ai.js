// OpenAI (Responses API) per capire le risposte a voce e in chat.
// Le prenotazioni le fa sempre il server: l'IA capisce l'intenzione, non decide da sola.
const MODEL = process.env.OPENAI_MODEL || "gpt-5.4-mini-2026-03-17";
// Al telefono serve velocità: modello rapido dedicato (se non indicato, lo stesso).
const VOICE_MODEL = process.env.OPENAI_VOICE_MODEL || MODEL;
const EFFORT = process.env.OPENAI_REASONING_EFFORT || "";

const RULES = `Sei Coperto, l'assistente del quartiere che organizza "un posto a tavola": appuntamenti di prevenzione con colazione dopo, e momenti di comunità.
Parli italiano semplice e caldo, frasi brevi, come una vicina gentile. Non fai diagnosi, non dai consigli medici, non parli di farmaci o terapie, non interpreti esami: per questo rimandi al medico di famiglia.
Per gli screening basta prenotare: la ASL manda l'appuntamento via email e qualche giorno prima telefona per chiedere conferma. Per i vaccini serve l'invito della ASL; per i prelievi serve la richiesta del medico.`;

async function ask(input, schema, maxTokens = 500, model = MODEL) {
  if (!process.env.OPENAI_API_KEY) return null;
  try {
    const res = await fetch("https://api.openai.com/v1/responses", {
      method: "POST",
      headers: { authorization: `Bearer ${process.env.OPENAI_API_KEY}`, "content-type": "application/json" },
      signal: AbortSignal.timeout(20_000),
      body: JSON.stringify({
        model,
        max_output_tokens: maxTokens,
        ...(EFFORT && model === MODEL ? { reasoning: { effort: EFFORT } } : {}),
        input: [{ role: "system", content: RULES }, ...input],
        text: { format: { type: "json_schema", name: "risposta", schema, strict: true } },
      }),
    });
    const body = await res.json();
    if (!res.ok) throw new Error(`${res.status} ${body.error?.message ?? ""}`);
    const text = (body.output ?? []).filter((o) => o.type === "message").flatMap((o) => o.content ?? [])
      .filter((c) => c.type === "output_text").map((c) => c.text).join("");
    return JSON.parse(text);
  } catch (err) {
    console.warn("[ia]", err.message);
    return null;
  }
}

const VOICE_SCHEMA = {
  type: "object",
  properties: {
    intent: { type: "string", enum: ["si", "no", "altro_giorno", "domanda", "non_capito"] },
    companions: { type: "integer", description: "quante persone porta con sé (0 se viene da sola)" },
    companionNames: { type: "array", items: { type: "string" } },
    reply: { type: "string", description: "risposta breve da dire al telefono, massimo 2 frasi" },
  },
  required: ["intent", "companions", "companionNames", "reply"],
  additionalProperties: false,
};

/** Interpreta ciò che la persona ha detto al telefono. */
export async function understandVoice(said, event) {
  const details = `Titolo: ${event.title}${event.prevention ? ` (${event.label})` : ""}. Quando: ${new Date(event.date).toLocaleString("it-IT", { weekday: "long", day: "numeric", month: "long", hour: "2-digit", minute: "2-digit", timeZone: "Europe/Rome" })}. Dove: ${event.place}. Organizza: ${event.host}. Dopo: ${event.breakfast ?? "niente"}. Note: ${event.note ?? ""}. Posti liberi: ${event.seats - event.taken}.`;
  const res = await ask([{ role: "user", content: `Sei al telefono con una persona che un familiare ha segnato a questo evento, e le hai chiesto se conferma. ${details}\nLa persona ha detto: "${said}".\nCapisci se accetta (si), rifiuta (no), chiede informazioni (domanda) o non è chiaro (non_capito); se porta qualcuno, quanti e come si chiamano.\nIn "reply" scrivi cosa dire ad alta voce: italiano parlato, caldo, dando del tu, massimo una frase breve, senza elenchi né simboli. Se è una domanda, rispondi usando solo i dati qui sopra.` }], VOICE_SCHEMA, 500, VOICE_MODEL);
  if (res) return res;
  // Riserva senza IA: parole chiave.
  const t = said.toLowerCase();
  const yes = yesNo(t) === "si" || /vengo|volentieri/.test(t);
  const no = yesNo(t) === "no" || /non posso|non vengo/.test(t);
  const companions = /\b(con|porto)\b/.test(t) ? 1 : 0;
  return { intent: yes ? "si" : no ? "no" : "non_capito", companions, companionNames: [], reply: yes ? "Perfetto!" : no ? "Va bene, nessun problema." : "Scusi, non ho capito." };
}

const CHAT_SCHEMA = {
  type: "object",
  properties: {
    reply: { type: "string" },
    action: {
      type: "object",
      properties: {
        type: { type: "string", enum: ["prenota", "nessuna"] },
        eventId: { type: "string" },
        companions: { type: "integer" },
      },
      required: ["type", "eventId", "companions"],
      additionalProperties: false,
    },
  },
  required: ["reply", "action"],
  additionalProperties: false,
};

/** Chatbot (Telegram, WhatsApp): risponde e, se la persona lo chiede chiaramente, propone una prenotazione. */
export async function chat(history, events) {
  const list = events.map((e) => `- id=${e.id} | ${e.title}${e.prevention ? ` (${e.label})` : ""} | ${new Date(e.date).toLocaleString("it-IT", { weekday: "long", day: "numeric", month: "long", hour: "2-digit", minute: "2-digit" })} | ${e.place} | posti liberi ${Math.max(0, e.seats - e.taken)}${e.requirement === "aslInvitation" ? " | serve invito ASL" : e.requirement === "doctorRequest" ? " | serve richiesta del medico" : ""}`).join("\n");
  const res = await ask([
    { role: "system", content: `Tavole disponibili:\n${list}\nSe la persona chiede di prenotare una tavola precisa, metti action.type="prenota" con l'id e quante persone porta. Altrimenti action.type="nessuna" e eventId="". Risposte brevi, massimo 4 righe.` },
    ...history,
  ], CHAT_SCHEMA, 700);
  return res ?? { reply: "Ciao! Scrivi per esempio «cosa c'è domani?» oppure «prenota la camminata».", action: { type: "nessuna", eventId: "", companions: 0 } };
}

export const aiStatus = () => (process.env.OPENAI_API_KEY ? `OpenAI ${MODEL}${VOICE_MODEL !== MODEL ? ` · telefono ${VOICE_MODEL}` : ""}` : "spenta (parole chiave)");


// ---------------- Proposte di eventi dei cittadini ----------------
export const COMMUNITY_KINDS = ["cena", "pranzo", "camminata", "carte", "cucina"];

const DRAFT = {
  type: "object",
  properties: {
    kind: { type: "string", enum: [...COMMUNITY_KINDS, "nessuno"] },
    title: { type: "string" },
    dateISO: { type: "string", description: "data e ora in formato ISO 8601 con fuso Europe/Rome, oppure stringa vuota se non è ancora chiara" },
    place: { type: "string" },
    seats: { type: "integer" },
    description: { type: "string" },
  },
  required: ["kind", "title", "dateISO", "place", "seats", "description"],
  additionalProperties: false,
};

const PROPOSE_SCHEMA = {
  type: "object",
  properties: {
    reply: { type: "string", description: "risposta da mostrare o dire, massimo 3 frasi, una sola domanda alla volta" },
    draft: DRAFT,
    ready: { type: "boolean", description: "true solo se ci sono tipo, titolo, data e ora, luogo e posti" },
  },
  required: ["reply", "draft", "ready"],
  additionalProperties: false,
};

/** Aiuta un cittadino a trasformare un'idea ("voglio giocare a carte") in una proposta completa. */
/** Riconosce un sì o un no detto a voce, con o senza accenti e punteggiatura. */
export function yesNo(text) {
  const t = String(text).toLowerCase().normalize("NFD").replace(/[\u0300-\u036f]/g, "").replace(/[^a-z' ]/g, " ").replace(/\s+/g, " ").trim();
  if (/^(no|no no|non (lo |la )?mandare|non ancora|aspetta)\b/.test(t)) return "no";
  if (/(^| )(si|certo|va bene|ok|okay|d'accordo|daccordo|esatto|perfetto|confermo|mandala|mandalo|invia|inviala|benissimo)( |$)/.test(t)) return "si";
  return null;
}

const YES_WORDS = /^(si|sisi|certo|certamente|sicuro|bene|ok|okay|d'accordo|daccordo|esatto|perfetto|confermo|confermato|vengo|verro|volentieri|benissimo|assolutamente)$/;
const NO_WORDS = /^(no|nono|impossibile)$/;
const FILLER = /^(va|che|ci|sono|saro|e|eh|ah|io|grazie|mille|molto|tanto|mi|dispiace|posso|riesco|venire|non|come|perche|ciao|buongiorno|coperto)$/;

/** Sì o no alla telefonata di conferma, senza IA. Accetta solo frasi fatte di parole di risposta:
 *  rumori e conversazioni vicine danno null. */
export function quickConfirm(text) {
  const t = String(text).toLowerCase().normalize("NFD").replace(/[̀-ͯ]/g, "").replace(/[^a-z' ]/g, " ").replace(/\s+/g, " ").trim();
  if (!t) return null;
  if (/^(e )?(come|perche) no$/.test(t)) return "si";
  const words = t.split(" ");
  if (words.length > 7 || !words.every((w) => YES_WORDS.test(w) || NO_WORDS.test(w) || FILLER.test(w))) return null;
  const negated = /\bnon (posso|vengo|verro|confermo|riesco|ci sono|ci saro)\b/;
  const no = negated.test(t) || words.some((w) => NO_WORDS.test(w));
  const rest = t.replace(new RegExp(negated.source, "g"), "");
  const yes = rest.split(" ").some((w) => YES_WORDS.test(w)) || /\bci (sono|saro)\b/.test(rest);
  return yes === no ? null : yes ? "si" : "no";
}

export async function proposalChat(history, { voice = false, draft = null } = {}) {
  const now = new Date().toLocaleString("it-IT", { weekday: "long", day: "numeric", month: "long", year: "numeric", hour: "2-digit", minute: "2-digit", timeZone: "Europe/Rome" });
  const res = await ask([
    { role: "system", content: `Oggi è ${now}. Aiuti un abitante del quartiere a proporre un evento di comunità aperto a tutti (cena, pranzo, camminata, carte, laboratorio di cucina). Deve essere VELOCISSIMO: tutto in 20-30 secondi.
Ricava tutto quello che puoi dalla prima frase. Valori predefiniti se non detti: posti = 10; mai più di 12 posti per evento (se ne chiedono di più, metti 12); titolo e descrizione li inventi sempre tu (titolo simpatico, descrizione di una riga, "gratuito e aperto a tutti").
Fai AL MASSIMO UNA domanda in tutta la conversazione, e solo se manca davvero il giorno/ora o il luogo; se manca solo l'ora scegli tu: mattina = 10, pomeriggio = 16, sera = 20, nessuna indicazione = 16. Non chiedere mai conferme su valori che hai scelto tu.
Il luogo deve essere pubblico o di un ente (circolo, parrocchia, centro anziani, parco, biblioteca): se dicono casa propria, proponi il circolo del quartiere e vai avanti senza chiedere.
Gli eventi di prevenzione (screening, vaccini, prelievi, donazioni) li organizza solo la ASL: se li chiedono, dillo in una frase. Niente vendite, attività sanitarie, marchi.
Appena hai cosa, quando e dove: ready=true e reply = riepilogo brevissimo (massimo 12 parole, es. "Carte, domani alle 16 al circoletto.") ${voice ? "SENZA domanda finale (la aggiunge il sistema)." : "seguito da \"La mando?\""}.
${voice ? "Stai parlando al telefono: frasi cortissime, dando del Lei." : "Chat: tono caldo, dai del tu, frasi cortissime."}${draft ? `\nBozza raccolta finora (non richiedere ciò che c'è già): ${JSON.stringify(draft)}` : ""}` },
    ...history,
  ], PROPOSE_SCHEMA, 800, voice ? VOICE_MODEL : MODEL);
  if (res?.draft) res.draft.seats = Math.min(12, res.draft.seats);
  return res ?? { reply: "Raccontami cosa vorresti fare con i vicini: per esempio una partita a carte, una camminata o una cena.", draft: { kind: "nessuno", title: "", dateISO: "", place: "", seats: 0, description: "" }, ready: false };
}

const REVIEW_SCHEMA = {
  type: "object",
  properties: {
    decision: { type: "string", enum: ["consigliata", "da_modificare", "sconsigliata"] },
    reasons: { type: "array", items: { type: "string" }, description: "2-4 motivi brevi" },
    suggestion: { type: "string", description: "un consiglio concreto per migliorarla, o stringa vuota" },
  },
  required: ["decision", "reasons", "suggestion"],
  additionalProperties: false,
};

/** Prima valutazione automatica della proposta. Decide sempre una persona: l'IA consiglia soltanto. */
export async function reviewProposal(p) {
  const res = await ask([{ role: "user", content: `Valuta questa proposta di evento di comunità per la Casa di Comunità del quartiere.
Proposta: ${JSON.stringify({ tipo: p.kind, titolo: p.title, quando: p.dateISO, dove: p.place, posti: p.seats, descrizione: p.description })}
Criteri: aperta a tutti e gratuita (niente vendite o pubblicità); niente attività sanitarie, diagnosi o consigli medici (la prevenzione è della ASL); nessun marchio; luogo pubblico o di un ente, sicuro e accessibile; orario e numero di posti ragionevoli; utile contro l'isolamento e per stare insieme.` }], REVIEW_SCHEMA, 500);
  return res ?? { decision: "da_modificare", reasons: ["Valutazione automatica non disponibile: serve una persona."], suggestion: "" };
}


const KIND_LABEL = { cena: "Cena", pranzo: "Pranzo", camminata: "Camminata", carte: "Carte", cucina: "Cucina insieme" };

/** La bozza è completa? (tipo, data, luogo) */
export function isComplete(d) {
  return !!(d && COMMUNITY_KINDS.includes(d.kind) && d.place && d.dateISO && !Number.isNaN(Date.parse(d.dateISO)));
}

/** Riepilogo brevissimo e sempre uguale: "Carte, giovedì alle 16, al Circoletto del paese." */
export function summary(d) {
  const date = new Date(d.dateISO);
  const today = new Date();
  const days = Math.round((new Date(date.toDateString()) - new Date(today.toDateString())) / 864e5);
  const day = days === 0 ? "oggi" : days === 1 ? "domani" : date.toLocaleDateString("it-IT", { weekday: "long", timeZone: "Europe/Rome" });
  const hour = date.toLocaleTimeString("it-IT", { hour: "numeric", minute: "2-digit", timeZone: "Europe/Rome" }).replace(":00", "");
  return `${KIND_LABEL[d.kind] ?? "Evento"}, ${day} alle ${hour}. Luogo: ${d.place}.`;
}
