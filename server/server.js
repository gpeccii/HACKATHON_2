// Tavola · server della demo: API per l'app, diretta per il palco, telefonate e chatbot.
import http from "node:http";
import { spawn } from "node:child_process";
import { readFile } from "node:fs/promises";
import { extname, join, normalize } from "node:path";
import { networkInterfaces } from "node:os";
import { fileURLToPath } from "node:url";
import { WebSocketServer } from "ws";
import { Tavola } from "./src/state.js";
import { createTwilio } from "./src/twilio.js";
import { startTelegram } from "./src/telegram.js";
import { aiStatus, proposalChat, reviewProposal, COMMUNITY_KINDS, isComplete, summary } from "./src/ai.js";
import { audio, ttsStatus } from "./src/tts.js";
import { mailStatus, outboxMessages } from "./src/mailer.js";

const PORT = Number(process.env.TAVOLA_PORT || 3100);
const PUBLIC = join(fileURLToPath(new URL(".", import.meta.url)), "public");
const tavola = new Tavola();

// ---------- Tunnel pubblico (serve a Twilio per richiamare il server) ----------
let publicUrl = process.env.PUBLIC_URL?.replace(/\/$/, "") || null;
if (!publicUrl && process.env.TUNNEL !== "0") {
  const proc = spawn("cloudflared", ["tunnel", "--no-autoupdate", "--url", `http://localhost:${PORT}`], { stdio: ["ignore", "pipe", "pipe"] });
  const scan = (chunk) => {
    const m = String(chunk).match(/https:\/\/[a-z0-9-]+\.trycloudflare\.com/);
    if (m && !publicUrl) { publicUrl = m[0]; console.log(`[tunnel] ${publicUrl}`); broadcast({ type: "info", info: info() }); setTimeout(() => twilio.pointNumberHere(), 4000); }
  };
  proc.stdout.on("data", scan);
  proc.stderr.on("data", scan);
  proc.on("error", (err) => console.warn("[tunnel] cloudflared non disponibile:", err.message));
  process.on("exit", () => proc.kill());
}

const twilio = createTwilio(tavola, () => publicUrl);
// Con un indirizzo pubblico fisso (tunnel separato), collego subito il numero di telefono.
if (process.env.PUBLIC_URL) setTimeout(() => twilio.pointNumberHere(), 2000);
const telegram = startTelegram(tavola);

// ---------- WebSocket ----------
const clients = new Set();
const send = (ws, msg) => ws.readyState === 1 && ws.send(JSON.stringify(msg));
const broadcast = (msg) => { for (const ws of clients) send(ws, msg); };
tavola.on("state", (state) => broadcast({ type: "state", state }));
tavola.on("feed", (item) => broadcast({ type: "feed", item }));

const info = () => ({
  ai: aiStatus(), voice: ttsStatus(), mail: mailStatus(), twilio: twilio.enabled, publicUrl, phone: process.env.TWILIO_VOICE_FROM ?? null,
  callTo: process.env.CALL_TO ? process.env.CALL_TO.replace(/\d(?=\d{3})/g, "•") : null,
  telegram: telegram.enabled ? telegram.username : null,
  whatsappWebhook: publicUrl ? `${publicUrl}/twilio/whatsapp` : null,
  lan: Object.values(networkInterfaces()).flat().filter((i) => i?.family === "IPv4" && !i.internal).map((i) => `http://${i.address}:${PORT}`),
});

// ---------- Proposte dei cittadini (chat dell'app) ----------
const chatSessions = new Map();
async function proposeChat(b) {
  const id = String(b.session ?? "anon");
  const history = chatSessions.get(id) ?? [];
  history.push({ role: "user", content: String(b.text ?? "").slice(0, 600) });
  const r = await proposalChat(history.slice(-12));
  // Bozza completa = pronta: riepilogo sempre uguale, niente domande in più.
  const ready = isComplete(r.draft) && !!r.draft.title;
  const reply = ready ? `${summary(r.draft)} La mando?` : r.reply;
  history.push({ role: "assistant", content: reply });
  chatSessions.set(id, history);
  return { ...r, reply, ready };
}
function submitProposal(b) {
  const d = b.draft ?? {};
  if (!COMMUNITY_KINDS.includes(d.kind)) throw new Error("Si possono proporre solo eventi di comunità: la prevenzione la organizza la ASL.");
  if (!d.title || !d.place) throw new Error("Manca il titolo o il luogo.");
  const p = tavola.addProposal(d, { by: String(b.by || "Un vicino").slice(0, 40), via: b.via ?? "app" });
  reviewProposal(p).then((r) => tavola.setReview(p.id, r));
  if (b.session) chatSessions.delete(String(b.session));
  return p;
}

// ---------- API ----------
const routes = {
  "GET /api/state": () => tavola.snapshot(),
  "GET /api/info": () => info(),
  "POST /api/book": (b) => {
    const e = tavola.event(b.eventId);
    const email = typeof b.email === "string" && /^[^@\s]+@[^@\s]+\.[^@\s]+$/.test(b.email) ? b.email.trim() : null;
    if (e?.prevention && !email) throw new Error("Per l'appuntamento ASL serve un indirizzo email valido.");
    if (e?.prevention && b.emailConsent !== true) throw new Error("Serve il consenso all'uso dell'email per la conferma.");
    return tavola.book(b.eventId, { who: b.who ?? "App", companions: b.companions ?? [], role: b.role ?? "guest", via: b.via ?? "app", email });
  },
  "POST /api/asl/confirm": (b) => tavola.confirmByASL(String(b.bookingId)),
  "GET /api/outbox": () => outboxMessages(),
  "POST /api/cancel": (b) => (tavola.cancel(b.bookingId), { ok: true }),
  "POST /api/answer": (b) => tavola.answer(Number(b.index), b.ageGroup, b.neighborhood),
  "POST /api/donate": (b) => (tavola.donate(Number(b.amount) || 0), { ok: true }),
  "POST /api/reset": () => (tavola.reset(), { ok: true }),
  "POST /api/propose/chat": (b) => proposeChat(b),
  "POST /api/proposals": (b) => submitProposal(b),
  "POST /api/proposals/decide": (b) => tavola.decide(String(b.id), !!b.approve, String(b.note ?? "").slice(0, 200)),
  // Il numero si usa solo se lo manda chi avvia la chiamata, oppure CALL_TO dal file .env.
  "POST /api/call": (b) => twilio.call({ to: b.to || process.env.CALL_TO, name: b.name ?? "", from: b.from ?? "", eventId: b.eventId ?? "mammo-sp", consent: b.consent === true }),
};

const MIME = { ".html": "text/html; charset=utf-8", ".js": "text/javascript", ".css": "text/css", ".jpg": "image/jpeg", ".svg": "image/svg+xml", ".png": "image/png" };

async function body(req) {
  let raw = "";
  for await (const c of req) { raw += c; if (raw.length > 1e6) throw new Error("troppo grande"); }
  return raw;
}

const server = http.createServer(async (req, res) => {
  const url = new URL(req.url, `http://${req.headers.host}`);
  try {
    if (url.pathname.startsWith("/audio/")) {
      const mp3 = audio(url.pathname.slice(7).replace(/\.mp3$/, ""));
      if (!mp3) { res.writeHead(404); return res.end(); }
      res.writeHead(200, { "content-type": "audio/mpeg" });
      return res.end(mp3);
    }
    if (req.method === "POST" && url.pathname.startsWith("/twilio/")) {
      const form = new URLSearchParams(await body(req));
      let xml = "<Response/>";
      if (url.pathname === "/twilio/voice/start") xml = await twilio.onStart(url);
      else if (url.pathname === "/twilio/voice/answer") xml = await twilio.onAnswer(url, form);
      else if (url.pathname === "/twilio/voice/status") twilio.onStatus(url, form);
      else if (url.pathname === "/twilio/whatsapp") xml = await twilio.onWhatsApp(form);
      else if (url.pathname === "/twilio/voice/inbound") xml = await twilio.onInbound(form);
      else if (url.pathname === "/twilio/voice/propose") xml = await twilio.onPropose(url, form);
      res.writeHead(200, { "content-type": "text/xml" });
      return res.end(`<?xml version="1.0" encoding="UTF-8"?>${xml}`);
    }
    const route = routes[`${req.method} ${url.pathname}`];
    if (route) {
      const raw = req.method === "POST" ? await body(req) : "";
      const result = await route(raw ? JSON.parse(raw) : {});
      res.writeHead(200, { "content-type": "application/json", "access-control-allow-origin": "*" });
      return res.end(JSON.stringify(result));
    }
    const path = normalize(join(PUBLIC, url.pathname === "/" ? "index.html" : url.pathname));
    if (!path.startsWith(PUBLIC)) { res.writeHead(403); return res.end(); }
    const data = await readFile(path);
    res.writeHead(200, { "content-type": MIME[extname(path)] ?? "application/octet-stream", "cache-control": "no-store" });
    res.end(data);
  } catch (err) {
    const notFound = err.code === "ENOENT";
    res.writeHead(notFound ? 404 : 400, { "content-type": "application/json" });
    res.end(JSON.stringify({ error: notFound ? "non trovato" : err.message }));
  }
});

const wss = new WebSocketServer({ server, path: "/ws" });
wss.on("connection", (ws) => {
  clients.add(ws);
  send(ws, { type: "state", state: tavola.snapshot() });
  send(ws, { type: "info", info: info() });
  ws.on("close", () => clients.delete(ws));
});

server.listen(PORT, () => {
  console.log(`\nTavola in ascolto su http://localhost:${PORT}`);
  console.log(`  IA: ${aiStatus()} · voce: ${ttsStatus()} · Twilio: ${twilio.enabled ? "attivo" : "spento"} · Telegram: ${telegram.enabled ? "attivo" : "spento"}`);
});
