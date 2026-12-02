# HACKATHON_2
Day 2 Hackathon Beautiful Minds Maxxi Roma

# Tavola · Un posto a tavola

**Beautiful Hack 2026 · Long Life Hack**

La prevenzione come un invito a pranzo. Ogni posto a tavola è un appuntamento fissato (screening, vaccino, prelievo, donazione) e dopo c'è la colazione insieme. Intorno, le tavole di tutti i giorni (cene, camminate, carte, cucina) che costruiscono la rete del quartiere.

## I quattro pilastri

1. **Tavole della prevenzione**, con appuntamento ASL e colazione dopo: screening della mammella, della cervice e del colon-retto, giornate vaccinali over 65 solo su invito, prelievi solo con richiesta del medico, donazione del sangue. L'app organizza la mattina: non suggerisce analisi e non mostra né interpreta risultati.
2. **Tavole della comunità**: cene, pranzi, camminate, carte, laboratori di cucina di Case di Comunità, parrocchie, associazioni e volontari.
3. **Caffè del Mattino**: una domanda al giorno con spiegazione e fonte ufficiale, risultati aggregati per età e quartiere ("i nonni vincono").
4. **Gioco del quartiere**: punti a tutti quelli seduti al tavolo (accompagnatori compresi, così non si capisce chi ha fatto cosa), tessera a timbri con le missioni, sfide collettive, classifica tra quartieri.

## La chicca: «Tavola ti chiama»

Una telefonata vera, per chi non usa lo smartphone. Tavola chiama, si presenta come assistente automatico del quartiere, racconta la tavola («giovedì c'è lo screening, con cornetto e cappuccino dopo») e chiede se tenere il posto. Si risponde **a voce** («sì, e porto mia sorella») o con i tasti. L'IA capisce l'intenzione e quante persone vengono, il server prenota, **il tavolo sullo schermo del palco si riempie in diretta** e il biglietto arriva **per SMS**. Un familiare può avviare la chiamata dall'app («Fai chiamare un familiare»).

La voce può essere quella di ElevenLabs (anche una voce clonata, con il consenso del titolare); senza chiave usa la voce italiana di Twilio.

## Le idee che lo distinguono

- **Screening in compagnia**: prenoti il posto e porti un'amica nello stesso turno.
- **Sfida del quartiere**: "San Paolo al 60% di mammografie, e la festa in piazza la offre il Municipio". Solo dati aggregati.
- **Chi accoglie**: alla donazione del sangue gli over 65 preparano la colazione per i ragazzi che donano.
- **Biglietto della tavola** con QR vero: si stampa, o lo prenota un familiare per chi non ha lo smartphone.
- **Il Caffè sulla tovaglietta**: la domanda del giorno stampata sulle tovagliette delle colazioni.
- **Punti regalati**: i punti non si spendono per sé, si regalano a un progetto del quartiere.

## Dati di riferimento

| Dato | Fonte |
|---|---|
| Adesione 2025: mammografia **58,4%**, screening cervicale **43,5%** | Osservatorio Nazionale Screening ([Quotidiano Sanità](https://www.quotidianosanita.it/studi-e-analisi/screening-oncologici-2025-pi-di-un-italiano-su-2-non-aderisce-migliora-la-mammografia-e-frena-lo-screening-cervicale-resta-il-divario-nord-sud/)) |
| **14%** degli over 65 in isolamento sociale (**32%** sopra gli 85), **29%** è una risorsa | ISS, PASSI d'Argento 2023-2024 ([Quotidiano Sanità](https://www.quotidianosanita.it/studi-e-analisi/anziani-il-rappresenta-una-risorsa-per-la-famiglia-ma-il-vive-in-isolamento-sociale/)) |
| Solo il **9%** degli over 65 mangia 5 porzioni di frutta e verdura | ISS, EpiCentro ([dataset](https://www.epicentro.iss.it/archivio/2024/6-6-2024)) |
| Circa il **40%** degli over 65 vive da solo | Osservasalute 2025 ([sintesi](https://osservatoriosullasalute.it/wp-content/uploads/2025/12/ro-2025-sintesi-def.pdf)) |

Tutti i dati di quartiere, gli eventi e le percentuali del Caffè nell'app sono **sintetici**.

## Regole rispettate

Non diagnostico; nessun intervento su farmaci o cure; dati sintetici; non commerciale; nessun marchio (le associazioni di donatori non sono nominate).

## Come si avvia

```bash
cd server && npm install && npm start
```

Il server (porta 3100) apre da solo un tunnel pubblico con `cloudflared`, che serve a Twilio per richiamarlo. Chiavi nel file `.env` (mai nel repository): `OPENAI_API_KEY`, `OPENAI_MODEL`, `TWILIO_ACCOUNT_SID`, `TWILIO_AUTH_TOKEN`, `TWILIO_VOICE_FROM`, `CALL_TO` (numero di prova), facoltativi `ELEVENLABS_API_KEY`, `ELEVENLABS_VOICE_ID`, `TAVOLA_TELEGRAM_BOT_TOKEN`. Schermo del palco: http://localhost:3100. Chatbot WhatsApp: impostare nella sandbox Twilio il webhook `<tunnel>/twilio/whatsapp`.

## L'app

App iPhone in SwiftUI (iOS 27, Xcode 27), in `ios/Tavola.xcodeproj`. Testi con Dynamic Type, pulsanti alti almeno 56 punti, alto contrasto, stati indicati anche con simboli e non solo con il colore. Si collega al server in tempo reale (`http://localhost:3100` sul simulatore); senza server usa i dati sintetici locali (`ios/Tavola/Model/SampleData.swift`).

Foto: Unsplash, con la Unsplash License (uso libero, attribuzione non obbligatoria).

## Licenza

PolyForm Noncommercial 1.0.0: uso, copia e modifica consentiti solo per scopi non commerciali. Testo: https://polyformproject.org/licenses/noncommercial/1.0.0/
