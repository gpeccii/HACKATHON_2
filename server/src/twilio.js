// "Tavola ti chiama": telefonata vera con riconoscimento vocale (Twilio) + IA + voce (ElevenLabs o Twilio).
// Più SMS con il biglietto e chatbot WhatsApp (sandbox Twilio).
import { understandVoice, quickConfirm, chat, proposalChat, reviewProposal, COMMUNITY_KINDS, yesNo, isComplete, summary } from "./ai.js";
import { synthesize } from "./tts.js";

// Riconoscimento vocale robusto: modello per telefonate, parole attese, e il rumore non interrompe la voce.
const HINTS = "sì,no,certo,va bene,carte,burraco,briscola,scopa,camminata,passeggiata,cena,pranzo,cucina,domani,oggi,lunedì,martedì,mercoledì,giovedì,venerdì,sabato,domenica,mattina,pomeriggio,sera,circolo,circoletto,parrocchia,parco,centro anziani,biblioteca,non chiamatemi più";
const LISTEN = `input="speech dtmf" numDigits="1" language="it-IT" speechModel="phone_call" hints="${HINTS}" bargeIn="false" speechTimeout="auto" actionOnEmptyResult="true" method="POST"`;

// Telefonata di conferma: si aspetta solo un sì o un no, quindi basta un secondo di silenzio per rispondere.
const CONFIRM_HINTS = "sì,no,certo,va bene,confermo,vengo,ci sono,volentieri,non posso,non vengo,non chiamatemi più";
const LISTEN_CONFIRM = `input="speech dtmf" numDigits="1" language="it-IT" speechModel="phone_call" hints="${CONFIRM_HINTS}" bargeIn="false" speechTimeout="1" actionOnEmptyResult="true" method="POST"`;

const esc = (s) => String(s).replace(/[<>&"']/g, (c) => ({ "<": "&lt;", ">": "&gt;", "&": "&amp;", '"': "&quot;", "'": "&apos;" }[c]));

export function createTwilio(tavola, getPublicUrl) {
  const sid = process.env.TWILIO_ACCOUNT_SID, token = process.env.TWILIO_AUTH_TOKEN;
  const from = process.env.TWILIO_VOICE_FROM;
  const enabled = !!(sid && token && from);
  const auth = enabled ? "Basic " + Buffer.from(`${sid}:${token}`).toString("base64") : "";
  const chats = new Map(); // numero WhatsApp -> cronologia
  // Elenco di esclusione: chi ha chiesto di non essere più chiamato (in memoria per la demo).
  const doNotCall = new Set();
  const normalize = (n) => String(n ?? "").replace(/[^\d+]/g, "");

  async function api(path, form) {
    const res = await fetch(`https://api.twilio.com/2010-04-01/Accounts/${sid}/${path}`, {
      method: "POST", headers: { authorization: auth, "content-type": "application/x-www-form-urlencoded" }, body: new URLSearchParams(form),
    });
    const json = await res.json().catch(() => ({}));
    if (!res.ok) throw new Error(json.message ?? `errore ${res.status}`);
    return json;
  }

  // Frase parlata: audio ElevenLabs se c'è, altrimenti <Say> italiano.
  async function speak(text) {
    const id = await synthesize(text);
    const base = getPublicUrl();
    return id && base ? `<Play>${esc(`${base}/audio/${id}.mp3`)}</Play>` : `<Say language="it-IT" voice="Polly.Bianca">${esc(text)}</Say>`;
  }

  /** Telefona a chi è stato segnato da un familiare: una sola domanda, sì o no. */
  async function call({ to, name = "", from: caller = "", eventId, consent = false }) {
    if (!consent) throw new Error("Serve il consenso: chiedi prima alla persona se è d'accordo a ricevere la chiamata.");
    if (doNotCall.has(normalize(to))) throw new Error("Questa persona ha chiesto di non essere chiamata.");
    if (!enabled) throw new Error("Twilio non configurato (TWILIO_ACCOUNT_SID, TWILIO_AUTH_TOKEN, TWILIO_VOICE_FROM)");
    const base = getPublicUrl();
    if (!base) throw new Error("Manca l'indirizzo pubblico: il tunnel non è ancora pronto");
    const event = tavola.event(eventId);
    if (!event) throw new Error("tavola non trovata");
    const callId = `c-${Date.now().toString(36)}`;
    const lines = script({ name, caller, event });
    const state = { id: callId, to: mask(to), toRaw: to, name, eventId, status: "in partenza", said: null, silences: 0, misses: 0, lines };
    tavola.calls[callId] = state;
    // Tutte le frasi sono pronte prima di chiamare: nessuna attesa mentre si parla.
    await Promise.all(Object.values(lines).map(synthesize));
    const res = await api("Calls.json", {
      To: to, From: from,
      Url: `${base}/twilio/voice/start?call=${callId}`,
      StatusCallback: `${base}/twilio/voice/status?call=${callId}`,
      StatusCallbackEvent: "ringing answered completed",
    });
    state.sid = res.sid;
    state.status = "squilla";
    tavola.log("chiamata", `📞 Coperto chiama ${name || state.to}: ${event.title}`, { callId });
    tavola.changed();
    return { callId, status: state.status };
  }

  /** Le frasi della telefonata, con giorno e ora veri dell'evento. */
  function script({ name, caller, event }) {
    // "nonna Maria" al telefono diventa "Maria".
    const who = String(name).trim().replace(/^(la |il )?(nonn[oa]|mamma|pap[àa]|zi[oa])\s+(?=\S)/i, "").slice(0, 40);
    const comma = who ? ` ${who}` : "";
    const by = String(caller).trim().slice(0, 40);
    const when = spokenWhen(event.date);
    return {
      ask: `Ciao${comma}, sono Coperto, l'assistente automatico. Ti chiamo da parte di ${by || "un tuo familiare"}: ti ha segnato per ${spokenEvent(event)}, ${when}, ${event.place}. Confermi che vieni? Dimmi sì o no.`,
      yes: `Grazie${comma}, ti ho mandato un SMS di riepilogo. Ciao!`,
      no: `Va bene${comma}, nessun problema. Ciao!`,
      unclear: "Scusa, non ho sentito. Dì sì o premi 1. Dì no o premi 2.",
      silence: who ? `${who}, ci sei? Dì sì o premi 1. Dì no o premi 2.` : "Ci sei? Dì sì o premi 1. Dì no o premi 2.",
      later: "Va bene, ci sentiamo un'altra volta. Ciao!",
      stop: "Va bene, non ti chiamo più. Ciao!",
    };
  }

  async function onStart(url) {
    const c = tavola.calls[url.searchParams.get("call")];
    if (!c) return `<Response><Say language="it-IT">Chiamata non trovata.</Say></Response>`;
    c.status = "in linea";
    tavola.log("chiamata", `🟢 ${c.name || c.to} ha risposto`, { callId: c.id });
    tavola.changed();
    // Un secondo per portare il telefono all'orecchio, poi subito la domanda.
    return gather(c, `<Pause length="1"/>${await speak(c.lines.ask)}`);
  }

  // Ascolta; anche il silenzio torna al server (actionOnEmptyResult) per chiedere "ci sei?".
  function gather(c, prompt) {
    const action = esc(`${getPublicUrl()}/twilio/voice/answer?call=${c.id}`);
    return `<Response><Gather ${LISTEN_CONFIRM} timeout="4" action="${action}">${prompt}</Gather></Response>`;
  }

  const hangUp = async (text) => `<Response>${await speak(text)}<Hangup/></Response>`;

  async function onAnswer(url, form) {
    const c = tavola.calls[url.searchParams.get("call")];
    if (!c) return `<Response><Hangup/></Response>`;
    const event = tavola.event(c.eventId);
    const digits = form.get("Digits");
    // I tasti vincono sulla voce: 1 = sì, 2 = no, anche se il microfono ha sentito altro.
    const key = digits === "1" ? "sì" : digits === "2" ? "no" : null;
    const said = (key ?? form.get("SpeechResult") ?? "").trim();

    // Silenzio: si richiede al massimo due volte, poi un saluto gentile.
    if (!said) {
      c.silences += 1;
      tavola.log("voce", "🤫 silenzio", { callId: c.id });
      if (c.silences > 2) {
        c.status = "da richiamare";
        tavola.changed();
        return hangUp(c.lines.later);
      }
      return gather(c, await speak(c.lines.silence));
    }
    c.said = said;
    c.silences = 0;
    tavola.log("voce", `🗣️ «${said}»`, { callId: c.id });
    tavola.changed();

    // Revoca del consenso, in qualsiasi momento della chiamata.
    if (/non (mi )?chiam|non voglio (essere|più)|cancellat|stop/i.test(said)) {
      doNotCall.add(normalize(c.toRaw));
      c.status = "non chiamare più";
      tavola.log("consenso", `🚫 ${c.name || c.to} ha chiesto di non essere più chiamata: aggiunta all'elenco di esclusione`, { callId: c.id });
      tavola.changed();
      return hangUp(c.lines.stop);
    }

    // Sì e no netti si capiscono subito; l'IA serve solo per le altre frasi.
    const quick = quickConfirm(said);
    const confidence = Number(form.get("Confidence") ?? 1);
    if (!quick && confidence < 0.35 && said.split(" ").length < 3) return gather(c, await speak(c.lines.unclear));
    const r = quick ? { intent: quick, companions: 0, companionNames: [] } : await understandVoice(said, event);

    if (r.intent === "si") {
      const names = r.companionNames.length ? r.companionNames : Array.from({ length: Math.max(0, r.companions) }, (_, i) => `Accompagnatore ${i + 1}`);
      let booking;
      try {
        booking = tavola.book(c.eventId, { who: c.name || "Chi ha risposto al telefono", companions: names, via: "telefono", phone: c.toRaw });
      } catch (err) {
        c.status = "posti finiti";
        tavola.changed();
        return hangUp(`Mi dispiace, ${err.message}. Ciao!`);
      }
      c.status = "prenotato";
      tavola.changed();
      sendTicket(c.toRaw, event, booking).catch((err) => tavola.log("sms", `SMS non inviato: ${err.message}`));
      return hangUp(c.lines.yes);
    }
    if (r.intent === "no" || r.intent === "altro_giorno") {
      c.status = "non questa volta";
      tavola.changed();
      return hangUp(c.lines.no);
    }
    c.misses += 1;
    if (c.misses >= 3) {
      c.status = "da richiamare";
      tavola.changed();
      return hangUp(c.lines.later);
    }
    // Domanda: risponde con i dati veri e richiede il sì o no.
    return gather(c, await speak(r.intent === "domanda" ? `${r.reply} Vieni? Sì o no?` : c.lines.unclear));
  }

  function onStatus(url, form) {
    const c = tavola.calls[url.searchParams.get("call")];
    if (!c) return;
    const s = form.get("CallStatus");
    const map = { ringing: "squilla", "in-progress": c.status, completed: c.status === "prenotato" ? "prenotato" : "conclusa", busy: "occupato", "no-answer": "nessuna risposta", failed: "non riuscita", canceled: "annullata" };
    c.status = map[s] ?? c.status;
    if (["busy", "no-answer", "failed"].includes(s)) tavola.log("chiamata", `📵 ${c.name || c.to}: ${c.status}`, { callId: c.id });
    tavola.changed();
  }

  async function sendTicket(to, event, booking) {
    if (!to) return;
    const when = new Date(event.date).toLocaleString("it-IT", { weekday: "long", day: "numeric", month: "long", hour: "2-digit", minute: "2-digit", timeZone: "Europe/Rome" });
    const body = `Coperto · Un posto a tavola\n${event.title}${event.prevention ? ` (${event.label})` : ""}\n${when}\n${event.place}${event.prevention ? "\nIn attesa della ASL: ti mandiamo un altro SMS con l'orario confermato" : ""}\nCodice: ${booking.code}${event.breakfast ? `\nDopo: ${event.breakfast}` : ""}`;
    await api("Messages.json", { To: to, From: from, Body: body });
    tavola.log("sms", `✉️ Biglietto inviato per SMS a ${mask(to)}`);
  }

  /** Chatbot WhatsApp (sandbox): stesse regole del telefono. */
  async function onWhatsApp(form) {
    const who = form.get("From");
    const text = (form.get("Body") ?? "").trim();
    const history = chats.get(who) ?? [];
    history.push({ role: "user", content: text });
    const r = await chat(history.slice(-8), tavola.events);
    let reply = r.reply;
    if (r.action.type === "prenota") {
      try {
        const b = tavola.book(r.action.eventId, { who: "Chat WhatsApp", companions: Array.from({ length: r.action.companions }, (_, i) => `Accompagnatore ${i + 1}`), via: "whatsapp" });
        reply += `\n\n🎟️ Codice: ${b.code}`;
      } catch (err) { reply += `\n\n(${err.message})`; }
    }
    history.push({ role: "assistant", content: reply });
    chats.set(who, history);
    return `<Response><Message>${esc(reply)}</Message></Response>`;
  }

  // ---------------- Chiamate in arrivo: "voglio proporre un evento" ----------------
  // Breve: chi chiama dice tutto in una frase. La trascrizione serve solo a preparare la proposta.
  const INBOUND_HELLO = "Ciao, sono Coperto, assistente automatico del quartiere. In una frase: cosa vuole organizzare, quando e dove?";
  for (const phrase of [INBOUND_HELLO, "Ok, grazie! Ciao.", "C'è un po' di rumore, me lo ripete?", "Ci sei? Mi dica cosa, quando e dove.", "Va bene, grazie. Ciao!"]) synthesize(phrase);
  const voiceSessions = new Map(); // CallSid -> { history, draft, phone }

  async function onInbound(form) {
    const sid = form.get("CallSid");
    voiceSessions.set(sid, { history: [], draft: null, phone: form.get("From"), confirming: false, silences: 0 });
    tavola.log("chiamata", `☎️ Chiamata in arrivo da ${mask(form.get("From"))}`);
    const hello = INBOUND_HELLO;
    return proposeGather(sid, await speak(hello));
  }

  function proposeGather(sid, prompt) {
    const action = esc(`${getPublicUrl()}/twilio/voice/propose?s=${encodeURIComponent(sid)}`);
    return `<Response><Gather ${LISTEN} timeout="6" action="${action}">${prompt}</Gather></Response>`;
  }

  async function onPropose(url, form) {
    const sid = url.searchParams.get("s");
    const v = voiceSessions.get(sid);
    if (!v) return `<Response><Hangup/></Response>`;
    const digits = form.get("Digits");
    const said = (form.get("SpeechResult") ?? (digits === "1" ? "sì" : digits === "2" ? "no" : "")).trim();
    if (!said) {
      v.silences += 1;
      if (v.silences > 2) return `<Response>${await speak("Non la sento. Può richiamare quando vuole. Buona giornata!")}<Hangup/></Response>`;
      return proposeGather(sid, await speak("Ci sei? Mi dica cosa, quando e dove."));
    }
    v.silences = 0;
    // Trascrizione poco affidabile e senza parole utili = rumore: si chiede di ripetere, senza ripartire da capo.
    const confidence = Number(form.get("Confidence") ?? 1);
    if (!digits && confidence < 0.35 && !yesNo(said) && said.split(" ").length < 3) {
      tavola.log("voce", `🔇 rumore ignorato («${said}»)`);
      return proposeGather(sid, await speak("C'è un po' di rumore, me lo ripete?"));
    }
    tavola.log("voce", `🗣️ «${said}»`);
    const complete = (d) => isComplete(d) && d.title;
    const answer = yesNo(said);
    // Un "sì" con la bozza completa invia subito, anche se non avevamo appena chiesto conferma.
    if (answer === "si" && complete(v.draft)) {
      const p = tavola.addProposal(v.draft, { by: "Chi ha chiamato", via: "telefono", phone: v.phone });
      reviewProposal(p).then((r) => tavola.setReview(p.id, r));
      voiceSessions.delete(sid);
      return `<Response>${await speak("Ok, grazie! Ciao.")}<Hangup/></Response>`;
    }
    if (answer === "no" && v.confirming) {
      v.confirming = false;
      return proposeGather(sid, await speak("Cosa cambio?"));
    }
    v.history.push({ role: "user", content: said });
    const r = await proposalChat(v.history.slice(-12), { voice: true, draft: v.draft });
    v.history.push({ role: "assistant", content: r.reply });
    if (r.draft.kind !== "nessuno") v.draft = { ...(v.draft ?? {}), ...Object.fromEntries(Object.entries(r.draft).filter(([, value]) => value !== "" && value !== 0)) };
    if (complete(v.draft)) {
      v.confirming = true;
      return proposeGather(sid, await speak(`${summary(v.draft)} La mando?`));
    }
    return proposeGather(sid, await speak(r.reply));
  }

  // Appuntamento ASL confermato per chi aveva prenotato al telefono: SMS con orario e ambulatorio.
  tavola.on("confirmed", async (b, e) => {
    if (!enabled || !b.phone) return;
    const when = new Date(b.slot).toLocaleString("it-IT", { weekday: "long", day: "numeric", month: "long", hour: "2-digit", minute: "2-digit", timeZone: "Europe/Rome" });
    await api("Messages.json", { To: b.phone, From: from, Body: `ASL · Appuntamento confermato: ${e.title} (${e.label}), ${when}, ${e.place} (${b.room}). Codice ${b.code}.` })
      .then(() => tavola.log("sms", `✉️ Conferma ASL inviata per SMS a ${mask(b.phone)}`))
      .catch((err) => tavola.log("sms", `SMS non inviato: ${err.message}`));
  });

  // Quando una proposta fatta al telefono viene decisa, avviso per SMS.
  tavola.on("decided", async (p) => {
    const phone = tavola.proposals.find((x) => x.id === p.id)?.phone;
    if (!enabled || !phone) return;
    const body = p.status === "approvata"
      ? `Coperto · La tua proposta «${p.title}» è stata approvata: ora è nell'app e chiunque può prenotare un posto. Grazie!`
      : `Coperto · La tua proposta «${p.title}» per ora non è stata approvata.${p.note ? ` Nota: ${p.note}` : ""} Puoi proporne un'altra quando vuoi.`;
    await api("Messages.json", { To: phone, From: from, Body: body }).catch((err) => tavola.log("sms", `SMS non inviato: ${err.message}`));
  });

  /** Fa rispondere il numero Twilio a questo server (l'indirizzo del tunnel cambia a ogni avvio). */
  async function pointNumberHere() {
    if (!enabled || process.env.TWILIO_INBOUND === "0") return;
    try {
      const list = await fetch(`https://api.twilio.com/2010-04-01/Accounts/${sid}/IncomingPhoneNumbers.json?PhoneNumber=${encodeURIComponent(from)}`, { headers: { authorization: auth } }).then((r) => r.json());
      const number = list.incoming_phone_numbers?.[0];
      if (!number) return;
      await api(`IncomingPhoneNumbers/${number.sid}.json`, { VoiceUrl: `${getPublicUrl()}/twilio/voice/inbound`, VoiceMethod: "POST" });
      console.log(`[twilio] il numero ${from} ora risponde a questo server`);
    } catch (err) {
      console.warn("[twilio] impostazione chiamate in arrivo non riuscita:", err.message);
    }
  }

  return { enabled, call, onStart, onAnswer, onStatus, onWhatsApp, onInbound, onPropose, pointNumberHere };
}

const SPOKEN_EVENT = {
  screeningMammella: "lo screening della mammella",
  screeningColon: "lo screening del colon-retto",
  vaccino: "la giornata vaccinale",
  prelievo: "i prelievi del mattino",
};
const spokenEvent = (e) => SPOKEN_EVENT[e.kind] ?? e.title;

/** "domani alle 9 e mezza", "venerdì 4 dicembre alle 11". */
function spokenWhen(date) {
  const zone = { timeZone: "Europe/Rome" };
  const d = new Date(date);
  const dayKey = (x) => x.toLocaleDateString("sv-SE", zone);
  const day = dayKey(d) === dayKey(new Date()) ? "oggi"
    : dayKey(d) === dayKey(new Date(Date.now() + 864e5)) ? "domani"
      : d.toLocaleDateString("it-IT", { weekday: "long", day: "numeric", month: "long", ...zone });
  const [h, m] = d.toLocaleTimeString("it-IT", { hour: "2-digit", minute: "2-digit", ...zone }).split(":").map(Number);
  return `${day} ${h === 1 ? "all'una" : `alle ${h}`}${m === 0 ? "" : m === 30 ? " e mezza" : ` e ${m}`}`;
}

const capitalize = (s) => s.charAt(0).toUpperCase() + s.slice(1);
const mask = (n) => String(n ?? "").replace(/\d(?=\d{3})/g, "•");
const spell = (code) => code.replace(/-/g, " ").split("").join(" ");
