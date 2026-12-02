// Email di conferma della ASL. Con SMTP configurato parte davvero;
// altrimenti finisce nella casella dimostrativa (/posta.html), per mostrarla sul palco.
import nodemailer from "nodemailer";

const outbox = [];
let transport = null;
if (process.env.SMTP_HOST && process.env.SMTP_USER && process.env.SMTP_PASS) {
  transport = nodemailer.createTransport({
    host: process.env.SMTP_HOST,
    port: Number(process.env.SMTP_PORT || 465),
    secure: Number(process.env.SMTP_PORT || 465) === 465,
    auth: { user: process.env.SMTP_USER, pass: process.env.SMTP_PASS },
  });
}

export const mailStatus = () => (transport ? `SMTP ${process.env.SMTP_HOST}` : "casella dimostrativa");
export const outboxMessages = () => outbox.slice(0, 20);

const esc = (s) => String(s ?? "").replace(/[&<>"]/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;" }[c]));

/** Conferma dell'appuntamento ASL, in HTML semplice e leggibile. */
export async function sendAppointmentEmail({ to, event, booking }) {
  const when = new Date(booking.slot).toLocaleString("it-IT", { weekday: "long", day: "numeric", month: "long", hour: "2-digit", minute: "2-digit", timeZone: "Europe/Rome" });
  const bring = event.requirement === "aslInvitation" ? "la lettera d'invito e la tessera sanitaria" : event.requirement === "doctorRequest" ? "la richiesta del medico e la tessera sanitaria; a digiuno dalla sera prima" : "la tessera sanitaria";
  const subject = `Appuntamento confermato: ${event.title} (${event.label})`;
  const text = `Gentile utente,\n\nla ASL conferma il suo appuntamento.\n\n${event.title}\nEsame: ${event.label}\nQuando: ${when}\nDove: ${event.place}, ${booking.room}\nCodice: ${booking.code}\nPortare: ${bring}.\n${event.breakfast ? `Dopo: ${event.breakfast}.\n` : ""}\nQualche giorno prima le telefoneremo per chiederle conferma. Per spostare o annullare l'appuntamento risponda a questa email.\n\nASL · Servizio screening (dati dimostrativi)`;
  const html = `<div style="font-family:-apple-system,Segoe UI,sans-serif;max-width:560px;margin:auto;color:#1d1d1f">
    <div style="background:#0b5cad;color:#fff;padding:18px 22px;border-radius:16px 16px 0 0;font-weight:700">ASL · Servizio screening (demo)</div>
    <div style="border:1px solid #e5e5ea;border-top:0;border-radius:0 0 16px 16px;padding:22px">
      <p>Gentile utente,<br>la ASL conferma il suo appuntamento.</p>
      <h2 style="margin:12px 0">${esc(event.title)}</h2>
      <p style="margin:6px 0">Esame: <b>${esc(event.label)}</b></p>
      <p style="font-size:18px;margin:6px 0"><b>${esc(when)}</b></p>
      <p style="margin:6px 0">${esc(event.place)} · ${esc(booking.room)}</p>
      <p style="margin:6px 0">Codice: <b style="font-family:monospace">${esc(booking.code)}</b></p>
      <p style="margin:6px 0">Portare: ${esc(bring)}.</p>
      ${event.breakfast ? `<p style="margin:6px 0">☕ Dopo: ${esc(event.breakfast)}.</p>` : ""}
      <p style="margin:6px 0">Qualche giorno prima le telefoneremo per chiederle conferma.</p>
      <p style="color:#6e6e73;font-size:14px;margin-top:18px">Per spostare o annullare risponda a questa email. Dati dimostrativi per l'hackathon.</p>
    </div></div>`;
  const message = { id: `m-${Date.now().toString(36)}`, t: Date.now(), to, subject, html, sent: false };
  if (transport) {
    try {
      await transport.sendMail({ from: process.env.SMTP_FROM || process.env.SMTP_USER, to, subject, text, html });
      message.sent = true;
    } catch (err) {
      message.error = err.message;
    }
  }
  outbox.unshift(message);
  return message;
}
