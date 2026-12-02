// Stato condiviso tra app iPhone, schermo del palco, telefonate e chatbot.
import { EventEmitter } from "node:events";
import { makeEvents, makeQuizStats, QUESTION } from "./data.js";
import { sendAppointmentEmail } from "./mailer.js";

export class Tavola extends EventEmitter {
  constructor() {
    super();
    this.reset();
  }

  reset() {
    this.events = makeEvents();
    this.bookings = [];
    this.quiz = makeQuizStats();
    this.points = 40;
    this.donated = 0;
    this.neighborhoods = { "San Paolo": 4310, Garbatella: 4620, Ostiense: 3180, Testaccio: 3940 };
    this.goal = { id: "mammografia", title: "Insieme al 60% di mammografie", current: 54.2, target: 60, national: 58.4, reward: "Se ci arriviamo, la festa in piazza di giugno la offre il Municipio." };
    this.feed = [];
    this.calls = {};
    this.proposals = [];
    this.changed();
  }

  event(id) { return this.events.find((e) => e.id === id); }

  log(kind, text, extra = {}) {
    const item = { t: Date.now(), kind, text, ...extra };
    this.feed.unshift(item);
    this.feed = this.feed.slice(0, 40);
    this.emit("feed", item);
  }

  changed() {
    clearTimeout(this._t);
    this._t = setTimeout(() => this.emit("state", this.snapshot()), 40);
  }

  /** Prenota uno o più posti. I punti vanno a tutti quelli al tavolo. */
  book(eventId, { who = "Qualcuno", companions = [], role = "guest", via = "app", email = null, phone = null } = {}) {
    const e = this.event(eventId);
    if (!e) throw new Error("tavola non trovata");
    const seats = 1 + companions.length;
    if (e.seats - e.taken < seats) throw new Error("non ci sono abbastanza posti");
    e.taken += seats;
    const booking = {
      id: `b-${Date.now().toString(36)}`, eventId, who, companions, role, via,
      code: `TV-${eventId.slice(0, 3).toUpperCase()}-${Math.floor(1000 + Math.random() * 9000)}`,
      // La prevenzione è un appuntamento della ASL: prima è una richiesta, poi la ASL conferma orario e ambulatorio.
      status: e.prevention ? "richiesta" : "confermato", slot: null, room: null, email, phone,
    };
    this.bookings.push(booking);
    this.points += 10;
    this.neighborhoods["San Paolo"] += 10 * seats;
    if (e.kind === "screeningMammella") this.goal.current = Math.min(this.goal.target + 3, +(this.goal.current + 0.4).toFixed(1));
    if (e.prevention) {
      this.log("asl", `📨 Richiesta di appuntamento alla ASL: ${e.title} (${who})`, { via, eventId });
      this.emit("booked", booking, e);
      this.changed();
      return booking;
    }
    this.log("prenotazione", `${who} prenota ${seats > 1 ? `${seats} posti` : "un posto"}: ${e.title}${companions.length ? ` (con ${companions.join(", ")})` : ""}`, { via, eventId, seats });
    this.emit("booked", booking, e);
    this.changed();
    return booking;
  }

  /** Una proposta di un cittadino: entra "in valutazione", l'IA la commenta, una persona decide. */
  addProposal(draft, { by = "Un vicino", via = "app", phone = null } = {}) {
    const p = {
      id: `p-${Date.now().toString(36)}`, by, via, phone,
      kind: draft.kind, title: draft.title, dateISO: draft.dateISO, place: draft.place,
      seats: Math.max(2, Math.min(12, Number(draft.seats) || 8)), description: draft.description,
      status: "in valutazione", review: null, createdAt: Date.now(),
    };
    this.proposals.unshift(p);
    this.points += 15;
    this.log("proposta", `💡 Nuova proposta di ${by}: ${p.title}`, { via });
    this.changed();
    return p;
  }

  setReview(id, review) {
    const p = this.proposals.find((x) => x.id === id);
    if (!p) return;
    p.review = review;
    p.status = "da approvare";
    this.log("proposta", `🤖 Valutazione IA di «${p.title}»: ${review.decision.replace("_", " ")}`);
    this.changed();
  }

  decide(id, approve, note = "") {
    const p = this.proposals.find((x) => x.id === id);
    if (!p || p.status === "approvata" || p.status === "rifiutata") return p;
    p.status = approve ? "approvata" : "rifiutata";
    p.note = note;
    if (approve) {
      this.points += 25;
      const photo = { cena: "tavolata", pranzo: "cucina2", camminata: "camminata", carte: "carte2", cucina: "cucina" }[p.kind] ?? "tavolata";
      const label = { cena: "Cena", pranzo: "Pranzo", camminata: "Camminata", carte: "Carte", cucina: "Laboratorio di cucina" }[p.kind] ?? "Evento";
      const date = p.dateISO && !Number.isNaN(Date.parse(p.dateISO)) ? new Date(p.dateISO).toISOString() : new Date(Date.now() + 3 * 864e5).toISOString();
      this.events.push({
        id: `ev-${p.id}`, lat: 41.859 + (Math.random() - 0.5) * 0.006, lon: 12.483 + (Math.random() - 0.5) * 0.008, kind: p.kind, label, prevention: false, title: p.title, date, place: p.place,
        host: `Proposto da ${p.by}`, seats: p.seats, taken: 1, breakfast: null, requirement: "none",
        note: p.description, welcomesHosts: false, photo, proposedBy: p.by,
        spoken: `${new Date(date).toLocaleString("it-IT", { weekday: "long", hour: "2-digit", minute: "2-digit", timeZone: "Europe/Rome" })} c'è ${p.title}, ${p.place}`,
      });
    }
    this.log("proposta", approve ? `✅ Approvata: ${p.title}` : `✖️ Non approvata: ${p.title}`);
    this.emit("decided", p);
    this.changed();
    return p;
  }

  /** La ASL conferma: assegna orario e ambulatorio e manda l'email. */
  async confirmByASL(bookingId) {
    const b = this.bookings.find((x) => x.id === bookingId);
    if (!b || b.status !== "richiesta") return b;
    const e = this.event(b.eventId);
    const confirmedBefore = this.bookings.filter((x) => x.eventId === b.eventId && x.status === "confermato").length;
    b.slot = new Date(new Date(e.date).getTime() + confirmedBefore * 10 * 60_000).toISOString();
    b.room = `Ambulatorio ${1 + (confirmedBefore % 3)}`;
    b.status = "confermato";
    this.log("asl", `✅ La ASL conferma: ${e.title}, ${new Date(b.slot).toLocaleTimeString("it-IT", { hour: "2-digit", minute: "2-digit", timeZone: "Europe/Rome" })}, ${b.room}`);
    if (b.email) {
      const m = await sendAppointmentEmail({ to: b.email, event: e, booking: b });
      this.log("email", m.sent ? `✉️ Email di conferma inviata a ${maskEmail(b.email)}` : `✉️ Email di conferma pronta per ${maskEmail(b.email)} (casella dimostrativa)`);
    }
    this.emit("confirmed", b, e);
    this.changed();
    return b;
  }

  cancel(bookingId) {
    const b = this.bookings.find((x) => x.id === bookingId);
    if (!b) return;
    this.event(b.eventId).taken -= 1 + b.companions.length;
    this.bookings = this.bookings.filter((x) => x.id !== bookingId);
    this.changed();
  }

  answer(index, ageGroup = "over65", neighborhood = "San Paolo") {
    const correct = index === QUESTION.correctIndex;
    const a = this.quiz.age[ageGroup] ?? this.quiz.age.over65;
    a[0] += correct ? 1 : 0; a[1] += 1;
    const n = this.quiz.neighborhood[neighborhood] ?? this.quiz.neighborhood["San Paolo"];
    n[0] += correct ? 1 : 0; n[1] += 1;
    this.points += 2;
    this.neighborhoods["San Paolo"] += 2;
    this.log("caffe", `Nuova risposta al Caffè del Mattino (${correct ? "giusta" : "sbagliata"})`);
    this.changed();
    return { correct };
  }

  donate(amount) {
    if (amount > 0 && this.points >= amount) { this.points -= amount; this.donated += amount; this.changed(); }
  }

  snapshot() {
    const pct = ([ok, tot]) => Math.round((ok / tot) * 100);
    return {
      events: this.events,
      bookings: this.bookings.map(({ email, phone, ...rest }) => ({ ...rest, email: email ? maskEmail(email) : null })),
      question: QUESTION,
      quiz: {
        age: Object.fromEntries(Object.entries(this.quiz.age).map(([k, v]) => [k, pct(v)])),
        neighborhood: Object.fromEntries(Object.entries(this.quiz.neighborhood).map(([k, v]) => [k, pct(v)])),
      },
      points: this.points,
      donated: this.donated,
      neighborhoods: this.neighborhoods,
      goal: this.goal,
      feed: this.feed.slice(0, 15),
      // Il numero completo e le frasi della telefonata restano sul server.
      calls: Object.values(this.calls).slice(-5).map(({ toRaw, lines, sid, ...rest }) => rest),
      proposals: this.proposals.slice(0, 30).map(({ phone, ...rest }) => rest),
    };
  }
}

function maskEmail(e) {
  const [user, domain] = String(e).split("@");
  return domain ? `${user.slice(0, 2)}•••@${domain}` : "•••";
}
