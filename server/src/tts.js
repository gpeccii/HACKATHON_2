// Voce della chiamata: ElevenLabs (anche voce clonata, con consenso) oppure, in mancanza, la voce italiana di Twilio.
import { createHash } from "node:crypto";

const cache = new Map(); // id -> Buffer mp3

export const ttsStatus = () => (process.env.ELEVENLABS_API_KEY && process.env.ELEVENLABS_VOICE_ID ? "ElevenLabs" : "voce italiana di Twilio");

/** Restituisce l'id dell'audio generato, o null se ElevenLabs non è configurato o fallisce. */
export async function synthesize(text) {
  const key = process.env.ELEVENLABS_API_KEY, voice = process.env.ELEVENLABS_VOICE_ID;
  if (!key || !voice) return null;
  const id = createHash("sha1").update(voice + text).digest("hex").slice(0, 16);
  if (cache.has(id)) return id;
  try {
    const res = await fetch(`https://api.elevenlabs.io/v1/text-to-speech/${encodeURIComponent(voice)}?output_format=mp3_44100_128`, {
      method: "POST",
      headers: { "xi-api-key": key, "content-type": "application/json", accept: "audio/mpeg" },
      signal: AbortSignal.timeout(15_000),
      body: JSON.stringify({ text, model_id: process.env.ELEVENLABS_MODEL || "eleven_flash_v2_5", language_code: "it", voice_settings: { stability: 0.45, similarity_boost: 0.85, style: 0.15, use_speaker_boost: true } }),
    });
    if (!res.ok) throw new Error(`${res.status} ${(await res.text()).slice(0, 200)}`);
    cache.set(id, Buffer.from(await res.arrayBuffer()));
    return id;
  } catch (err) {
    console.warn("[voce] ElevenLabs non disponibile:", err.message);
    return null;
  }
}

export const audio = (id) => cache.get(id);
