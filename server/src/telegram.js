// Chatbot Telegram di Tavola (long polling). Usa TAVOLA_TELEGRAM_BOT_TOKEN:
// un bot diverso da quello di BATTITO, perché Telegram permette un solo ascoltatore per bot.
import { chat } from "./ai.js";

export function startTelegram(tavola) {
  const token = process.env.TAVOLA_TELEGRAM_BOT_TOKEN;
  if (!token) return { enabled: false };
  const api = async (method, body) => {
    const res = await fetch(`https://api.telegram.org/bot${token}/${method}`, { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify(body ?? {}) });
    const json = await res.json();
    if (!json.ok) throw new Error(json.description);
    return json.result;
  };
  const chats = new Map();
  let offset = 0;
  const status = { enabled: true, username: null };

  tavola.on("booked", async (booking, event) => {
    for (const [chatId, h] of chats) if (h.lastBooking === booking.id) {
      await api("sendMessage", { chat_id: chatId, text: `🎟️ ${event.title}\nCodice: ${booking.code}` }).catch(() => {});
    }
  });

  async function handle(msg) {
    if (!msg?.text) return;
    const id = msg.chat.id;
    const h = chats.get(id) ?? { history: [] };
    if (msg.text.startsWith("/start")) {
      chats.set(id, h);
      return api("sendMessage", { chat_id: id, text: "Ciao! Sono Coperto 🍽️ Ti trovo un posto a tavola nel quartiere: screening con colazione, camminate, carte, cene. Chiedimi per esempio «cosa c'è domani?»" });
    }
    h.history.push({ role: "user", content: msg.text });
    const r = await chat(h.history.slice(-8), tavola.events);
    let reply = r.reply;
    if (r.action.type === "prenota") {
      try {
        const b = tavola.book(r.action.eventId, { who: msg.from?.first_name ?? "Chat Telegram", companions: Array.from({ length: r.action.companions }, (_, i) => `Accompagnatore ${i + 1}`), via: "telegram" });
        h.lastBooking = b.id;
        reply += `\n\n🎟️ Codice: ${b.code}`;
      } catch (err) { reply += `\n\n(${err.message})`; }
    }
    h.history.push({ role: "assistant", content: reply });
    chats.set(id, h);
    await api("sendMessage", { chat_id: id, text: reply });
  }

  (async () => {
    try { status.username = (await api("getMe")).username; console.log(`[telegram] @${status.username}`); }
    catch (err) { console.warn("[telegram]", err.message); status.enabled = false; return; }
    for (;;) {
      try {
        const updates = await api("getUpdates", { offset, timeout: 25, allowed_updates: ["message"] });
        for (const u of updates) { offset = u.update_id + 1; handle(u.message).catch((e) => console.warn("[telegram]", e.message)); }
      } catch (err) { console.warn("[telegram]", err.message); await new Promise((r) => setTimeout(r, 3000)); }
    }
  })();
  return status;
}
