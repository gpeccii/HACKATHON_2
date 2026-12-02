// Dati sintetici della demo (stessi dell'app iPhone). Date relative a oggi.
const day = (offset, h, m = 0) => {
  const d = new Date();
  d.setDate(d.getDate() + offset);
  d.setHours(h, m, 0, 0);
  return d.toISOString();
};

export function makeEvents() {
  return [
    { id: "mammo-sp", lat: 41.8618, lon: 12.4868, kind: "screeningMammella", label: "Screening mammella", prevention: true, title: "Mattina dello screening mammografico", date: day(2, 8, 30), place: "Casa di Comunità Garbatella", host: "ASL e volontari del quartiere", seats: 24, taken: 17, breakfast: "Colazione al bar della Casa di Comunità: cornetto e cappuccino", requirement: "aslInvitation", note: "Per donne dai 50 ai 69 anni che hanno ricevuto la lettera. Puoi venire con un'amica nello stesso turno.", welcomesHosts: false, photo: "colazione", spoken: "giovedì mattina alle otto e mezza c'è la mattina dello screening mammografico alla Casa di Comunità, con cornetto e cappuccino dopo" },
    { id: "colon-sp", lat: 41.8555, lon: 12.4905, kind: "screeningColon", label: "Screening colon-retto", prevention: true, title: "Caffè colon-retto", date: day(1, 10, 0), place: "Farmacia comunale di piazza Navigatori", host: "ASL e farmacia comunale", seats: 40, taken: 21, breakfast: "Caffè offerto dal circolo anziani di fronte", requirement: "aslInvitation", note: "Dai 50 ai 69 anni, ogni due anni. Il kit si fa a casa: qui ti spiegano come.", welcomesHosts: false, photo: "cappuccino", spoken: "domani alle dieci c'è il Caffè colon-retto: si ritira in farmacia il kit per lo screening, e poi caffè insieme al circolo di fronte" },
    { id: "vax-65", lat: 41.8634, lon: 12.4896, kind: "vaccino", label: "Giornata vaccinale", prevention: true, title: "Giornata vaccinale over 65", date: day(3, 9, 30), place: "Casa di Comunità Garbatella", host: "ASL", seats: 60, taken: 38, breakfast: "Merenda dopo la vaccinazione con i ragazzi del servizio civile", requirement: "aslInvitation", note: "Solo con l'invito ufficiale della ASL.", welcomesHosts: false, photo: "tazza", spoken: "venerdì alle nove e mezza c'è la giornata vaccinale per gli over 65, con la merenda dopo" },
    { id: "prelievo", lat: 41.859, lon: 12.493, kind: "prelievo", label: "Prelievo del sangue", prevention: true, title: "Prelievi del mattino", date: day(3, 7, 30), place: "Punto prelievi di via Rosa Raimondi Garibaldi", host: "ASL", seats: 30, taken: 27, breakfast: "Colazione dopo il digiuno, al tavolo con chi ha fatto il prelievo con te", requirement: "doctorRequest", note: "Tavola organizza solo la mattina: non suggerisce analisi e non mostra né interpreta risultati. A digiuno dalla sera prima.", welcomesHosts: false, photo: "colazione", spoken: "venerdì alle sette e mezza ci sono i prelievi, e dopo la colazione tutti insieme" },
    { id: "dono", lat: 41.863, lon: 12.4835, kind: "donazione", label: "Donazione del sangue", prevention: true, title: "Mattina del dono", date: day(5, 8, 0), place: "Unità mobile in piazza Damiano Sauli", host: "Associazione di donatori del quartiere", seats: 20, taken: 9, breakfast: "Il ristoro dopo la donazione lo preparano gli over 65 del quartiere", requirement: "adultDonor", note: "I giovani donano, gli anziani accolgono: puoi prenotarti come chi accoglie.", welcomesHosts: true, photo: "cucina2", spoken: "domenica mattina c'è la mattina del dono in piazza, e servono nonni che accolgono i ragazzi con la colazione" },
    { id: "cena-par", lat: 41.8586, lon: 12.477, kind: "cena", label: "Cena", prevention: false, title: "Cena di quartiere", date: day(2, 20, 0), place: "Parrocchia di San Paolo, salone", host: "Parrocchia e volontari", seats: 50, taken: 31, breakfast: null, requirement: "none", note: "Ognuno porta un piatto. Tavoli misti tra generazioni.", welcomesHosts: false, photo: "tavolata", spoken: "giovedì sera alle otto c'è la cena di quartiere in parrocchia" },
    { id: "cammino", lat: 41.8569, lon: 12.479, kind: "camminata", label: "Camminata", prevention: false, title: "Gruppo di cammino", date: day(1, 9, 30), place: "Partenza dal parco Schuster", host: "Casa di Comunità", seats: 25, taken: 12, breakfast: null, requirement: "none", note: "Passo tranquillo, 45 minuti, con un conduttore formato.", welcomesHosts: false, photo: "camminata", spoken: "domani alle nove e mezza c'è il gruppo di cammino al parco" },
    { id: "carte", lat: 41.864, lon: 12.481, kind: "carte", label: "Carte", prevention: false, title: "Burraco del giovedì", date: day(3, 16, 0), place: "Centro anziani di via Ostiense", host: "Centro anziani", seats: 16, taken: 11, breakfast: null, requirement: "none", note: "Si insegna anche a chi non ha mai giocato.", welcomesHosts: false, photo: "carte", spoken: "venerdì alle quattro c'è il burraco al centro anziani" },
    { id: "cucina", lat: 41.8597, lon: 12.4842, kind: "cucina", label: "Laboratorio di cucina", prevention: false, title: "Cinque colori nel piatto", date: day(6, 11, 0), place: "Cucina della Casa di Comunità", host: "Volontari e scuola alberghiera", seats: 14, taken: 8, breakfast: null, requirement: "none", note: "Si cucina e si pranza insieme. Solo il 9% degli over 65 mangia 5 porzioni di frutta e verdura al giorno.", welcomesHosts: false, photo: "cucina", spoken: "lunedì alle undici c'è il laboratorio di cucina, e poi si pranza insieme" },
  ];
}

export const QUESTION = {
  id: "colon",
  text: "Tra i 50 e i 69 anni, ogni quanto si fa lo screening del colon-retto?",
  options: ["Ogni anno", "Ogni due anni", "Ogni cinque anni", "Solo se ci sono disturbi"],
  correctIndex: 1,
  explanation: "Ogni due anni la ASL invita a fare gratis la ricerca del sangue occulto nelle feci: un piccolo kit da fare a casa. Serve proprio quando non ci sono disturbi.",
  source: "Ministero della Salute e Osservatorio Nazionale Screening",
  sourceURL: "https://www.osservatorionazionalescreening.it",
};

// Risposte sintetiche di partenza per fascia d'età e quartiere: [giuste, totali].
export function makeQuizStats() {
  return {
    age: { under30: [38, 100], from30to64: [61, 100], over65: [72, 100] },
    neighborhood: { "San Paolo": [63, 100], Garbatella: [58, 100], Ostiense: [55, 100], Testaccio: [60, 100] },
  };
}
