# HACKATHON_2
Day 2 Hackathon Beautiful Minds Maxxi Roma


# ☕ Coperto

> **Il tuo posto è pronto. Sei coperto.**

**Coperto** è un'app pubblica e non commerciale che trasforma la prevenzione in un momento di comunità. L'ASL non manda più un invito a cui rispondere: ti riserva un **posto a tavola**, cioè un appuntamento già fissato, seguito da una colazione o un pasto insieme. Intorno ci sono gli eventi del quartiere, un quiz quotidiano e dei punti che premiano chi partecipa.

A tavola il **coperto** è il tuo posto apparecchiato. Nella salute, essere **coperti** significa essere protetti.

Progetto realizzato per **Long Life Hack · Hackathon 2** (2 dicembre, Roma).

| | |
|---|---|
| **Team** | **Brufen Force** · Alessio Buonomo · Andrea Margiacchi · Antonio Ferone · Gianmarco Pecci |
| **Challenge** | **02 · Cura Connessa** (principale) · 01 · Welfare & Comunità · 03 · Prevenzione (informazione) |
| **Stato** | Prototipo dimostrativo con dati sintetici |

---

## 📉 Il problema

Nel 2024 il Servizio Sanitario Nazionale ha spedito **17,9 milioni di inviti** agli screening oncologici. Hanno risposto **7,4 milioni** di persone: **più di 10 milioni di inviti sono rimasti senza risposta**.

| Indicatore | Dato |
|---|---|
| Adesione screening mammella (donne 50-69) | **53,8%** |
| Adesione screening cervice uterina (donne 25-64) | **42,0%** |
| Adesione screening colon-retto (50-69) | **35,8%**, 46,8% al Nord e 21,1% al Sud e Isole (dal 5,2% della Calabria al 66,4% della Valle d'Aosta) |
| Over 65 vaccinati contro l'influenza (2025-2026) | **49,8%**, obiettivo minimo 75% |
| Over 65 che vivono da soli | **4,6 milioni** oggi, **6,6 milioni** nel 2050 |
| Over 65 a rischio di isolamento sociale | **14%**, 19% al Sud, 32% tra gli over 85 |
| Over 65 che sono una risorsa (curano altri o fanno volontariato) | **29%** |

**L'intuizione:** chi non risponde a una lettera non risponde nemmeno alla seconda. Risponde a **qualcuno che lo aspetta**.

_Fonti: Osservatorio Nazionale Screening, La diffusione degli screening oncologici in Italia nel 2024; Ministero della Salute, coperture vaccinali antinfluenzali 2025-2026; ISTAT, Previsioni della popolazione e delle famiglie, base 1/1/2025; ISS, PASSI d'Argento 2023-2024; Rapporto Osservasalute 2025; OECD, State of Health in the EU, Italia 2025._

---

## 📱 L'app

Tre sezioni soltanto, facili da ricordare:

| Sezione | Cosa contiene |
|---|---|
| 🏠 **Home** | La data di oggi, il tuo prossimo posto, la domanda del giorno, la prevenzione in evidenza |
| 🗓️ **Eventi** | Tutti gli eventi in elenco o su mappa, i filtri e il pulsante per proporre un evento |
| 👤 **Io** | Livello, iscrizioni con lo stato, proposte, missioni, punti e traguardi del quartiere |

Intorno all'app ci sono quattro pagine web: il **palco** con il tavolo in diretta, la **pagina ASL**, la **moderazione** delle proposte e la **casella email dimostrativa**.

---

## 🍽️ Il tavolo

Ogni evento è un tavolo rotondo visto dall'alto, al massimo da 12 posti.

- **Una persona disegnata = un posto occupato.** Le sedie vuote sono i posti liberi.
- **Tu** sei in rosso; chi viene con te è accanto, con il suo nome.
- **In tempo reale:** quando qualcuno prenota, la sedia si riempie per tutti.

---

## 🎟️ Prevenzione

**Ogni posto al tavolo è un appuntamento**, con una colazione, un caffè o un pranzo insieme dopo.

- **Screening oncologici:** "Cornetto e mammellata" (mammella), "Pranzo e cervice" (cervice uterina, per ora solo nei dati di esempio dell'app), "Caffè co(lon)retto" (colon-retto). Non serve mostrare la lettera.
- **Giornate vaccinali** per gli over 65, solo su invito ufficiale dell'ASL.
- **Prelievi del sangue**, solo con la richiesta del medico. L'app non suggerisce analisi e non mostra né interpreta risultati.
- **Donazione del sangue:** si può donare o accogliere chi dona.

**Come si prenota**

1. Si tocca "Prenota il mio posto". L'email è quella dell'account e serve il consenso a usarla.
2. Il biglietto è **"In attesa della ASL"**.
3. La ASL conferma dalla sua pagina: il sistema assegna orario e ambulatorio e prepara l'email.
4. Il biglietto diventa **"Appuntamento confermato"**, con codice QR.

I testi dell'app spiegano che la ASL telefona qualche giorno prima per chiedere conferma: questa telefonata non è ancora realizzata.

---

## 🍝 Eventi di comunità

Cene, pranzi, camminate, carte, laboratori di cucina.

- **Elenco o mappa**, con filtri: Tutti, Prevenzione, Cibo, Svago, Movimento. La posizione si mostra solo se la persona la chiede.
- **Prenotazione immediata**, anche con un accompagnatore. Compare il banner "Hai il posto", senza QR.
- **Calendario:** dopo la prenotazione si può aggiungere l'evento al calendario del telefono.

**Proporre un evento:** si chatta con un assistente, che prepara la scheda (cosa, quando, dove, posti) e la invia. L'IA dà un primo parere, una **persona approva o rifiuta** e solo allora l'evento compare nell'app. La prevenzione la organizza solo la ASL.

---

## 📞 La telefonata al familiare

Per chi non usa lo smartphone. Dall'evento si tocca "Fai chiamare un familiare", si scrivono nome e numero e si dichiara che la persona è d'accordo.

> *"Ciao Antonio, sono Coperto, l'assistente automatico. Ti chiamo da parte di Alessio: ti ha segnato per lo screening del colon-retto, domani alle 10, Farmacia comunale di piazza Navigatori. Confermi che vieni? Dimmi sì o no."*

- **Una sola domanda**, detta per intero: voci e rumori non la interrompono.
- **Sì o no a voce, oppure tasto 1 o 2.** Tutto il resto viene ignorato.
- **Con il sì** il posto è prenotato, parte un SMS di riepilogo e al tavolo compare una persona in più. Per la prevenzione parte la richiesta alla ASL.
- **"Non chiamatemi più":** il numero viene escluso dalle chiamate.

---

## ☕ La domanda del giorno

- Una domanda a risposta multipla sulla prevenzione, con **spiegazione e fonte ufficiale**.
- Risposte giuste per **fascia d'età**, solo aggregate: *"I nonni vincono!"*
- Si può ridurre e riaprire quando si vuole.

---

## ⭐ Punti, livelli e missioni

- **+2** per la domanda del giorno, **+10** per ogni iscrizione, **+15** per una proposta inviata, **+25** se viene approvata.
- **Livelli e missioni**, come "Porta un vicino" o "Accogli chi dona".
- I punti si possono **regalare al quartiere** (20 alla volta, all'orto comune).
- **Traguardi di quartiere** sugli screening, confrontati con la media italiana.
- Nessun acquisto in app e nessuna pubblicità.

---

## 🔔 Notifiche

Solo con il consenso: promemoria la sera prima e due ore prima, conferma della ASL, esito delle proposte, domanda del giorno.

---

## ♿ Accessibilità

- **Telefonata** per chi non usa lo smartphone.
- **Testi che seguono le impostazioni del telefono**, riquadri che crescono con il testo, pulsanti grandi, contrasto alto.
- **VoiceOver** e **Riduci movimento**.
- **Elenco o mappa**, percorsi brevi, linguaggio semplice.

---

## 🤖 Intelligenza artificiale, con limiti chiari

L'AI qui non fa il medico. Fa il padrone di casa: accoglie, spiega, accompagna.

| Uso | Cosa fa |
|---|---|
| **Proposte di eventi** | Trasforma la chat in una scheda evento |
| **Parere sulle proposte** | Segnala vendite, marchi, attività sanitarie o luoghi poco adatti; decide una persona |
| **Chatbot** (facoltativi) | Rispondono sugli eventi e propongono una prenotazione |

La telefonata di conferma **non usa l'IA**: sì, no e tasti li riconosce il server. Nessuna diagnosi, nessuna stima del rischio, nessun consiglio su farmaci o terapie.

---

## 🔒 Privacy e dati

- **Consensi separati e revocabili:** servizio, assistente IA, suggerimenti, nome sulle proposte, posizione, notifiche. Solo il primo è necessario.
- **Email** mascherata nella pagina ASL; **numeri di telefono** mai nei dati pubblici.
- **Nome sulle proposte** solo se la persona lo sceglie, altrimenti "Un vicino".
- **Quiz** solo in forma aggregata.
- **Gli esiti degli esami non entrano mai nel sistema.**
- **Dati sintetici:** nessun dato sanitario reale.

---

## ✅ Rispetto del regolamento

- **Non commerciale:** niente vendite, acquisti in app, pubblicità o raccolta dati a fini di marketing.
- **Non diagnostico:** si basa solo sui criteri ufficiali di invito. Nessuna stima del rischio, nessuna interpretazione di sintomi o parametri.
- **Accanto al medico e al farmacista**, mai al loro posto.
- **Nessun intervento su farmaci o cure.**
- **Fonti ufficiali e dati aggregati o sintetici.**

---

## 🎬 La demo

1. La **domanda del giorno** e la sfida tra generazioni.
2. Un **evento di prevenzione**: il tavolo, la prenotazione, "In attesa della ASL", la conferma dalla pagina ASL.
3. Una **proposta in chat** che diventa evento dopo l'approvazione.
4. La **telefonata dal vivo**: il familiare conferma e al tavolo compare una persona in più.

---

## 🛠️ Tecnologia

| Parte | Tecnologie |
|---|---|
| **App iPhone e iPad** | Swift 6, SwiftUI, Observation, iOS 27. Nessuna libreria esterna |
| **Framework Apple** | MapKit e Core Location (mappa e posizione, solo su richiesta), EventKit (calendario), UserNotifications (promemoria), Core Image (codice QR) |
| **Server** | Node.js con JavaScript (moduli ES), server HTTP nativo, WebSocket con `ws`, email con `nodemailer` |
| **Pagine web** | HTML, CSS e JavaScript senza framework: palco, pagina ASL, moderazione, casella di posta dimostrativa |
| **Telefonate e SMS** | API Twilio: chiamata, riconoscimento vocale, tasti 1 e 2, SMS |
| **Voce** | ElevenLabs; in mancanza, la voce italiana di Twilio |
| **Intelligenza artificiale** | API OpenAI con risposte strutturate (JSON Schema). Il modello si imposta in `.env` |
| **Chatbot** | Telegram e WhatsApp, predisposti nel codice e facoltativi |
| **Indirizzo pubblico** | Cloudflare Tunnel, per far raggiungere il server da telefono e chiamate |

**Come funziona**

- **Tempo reale:** il server tiene lo stato dei tavoli e lo invia via WebSocket all'app e al palco. Quando qualcuno prenota, la sedia si riempie per tutti.
- **L'IA non decide da sola:** le prenotazioni le fa sempre il server. Nella telefonata i sì, i no e i tasti 1 e 2 sono riconosciuti da regole nel server, senza IA. Nelle proposte di eventi prepara la bozza e dà un primo parere, poi decide una persona.
- **Chiamata veloce:** le frasi della telefonata sono generate prima di chiamare.
- **Appuntamenti ASL:** richiesta, conferma con orario e ambulatorio, email. Senza un server di posta configurato, l'email finisce nella casella dimostrativa.
- **Tavolo e illustrazioni** sono disegnati in SwiftUI, senza immagini esterne.
- **Accessibilità:** testo dinamico, VoiceOver e Riduci movimento.

**Dati e limiti del prototipo**

- Eventi, sedi e persone sono sintetici; le statistiche citate vengono da fonti ufficiali.
- L'account è simulato e il nome di un accompagnatore passa nello stato condiviso del server.
- Lo stato è in memoria: riavviando il server si azzera. Per un progetto pilota servono un database, l'accesso protetto alle pagine ASL e moderazione e il collegamento al CUP.
- Le chiavi dei servizi stanno solo in `.env`, escluso dal repository; `.env.example` elenca quelle necessarie.
- Librerie e servizi di terze parti restano soggetti alle rispettive licenze e condizioni d'uso.

---

## 🗺️ Sviluppi futuri

- **Progetto pilota** in un'ASL, partendo dai quartieri con l'adesione più bassa, misurando l'adesione prima e dopo.
- **Telefonata di conferma della ASL** qualche giorno prima dell'appuntamento, con cambio giorno e operatore.
- **Account veri, database** e accesso protetto per ASL e moderazione.
- **Integrazione** con CUP e Fascicolo Sanitario Elettronico.
- **Coupon per colazioni** offerte dai locali di quartiere.
- **Altre lingue** e soglia minima di persone per i dati aggregati.
- **Posto Sospeso:** regalare i propri punti per tenere un posto a chi vive solo, accompagnato da un volontario.
- **Grande Tavolata:** un obiettivo di quartiere che sblocca una festa in piazza.

---

## 📜 Licenze

- **Codice sorgente:** [Licenza MIT](LICENSE)
- **Documentazione, testi, grafiche e video:** [Creative Commons Attribuzione - Non commerciale 4.0 Internazionale (CC BY-NC 4.0)](https://creativecommons.org/licenses/by-nc/4.0/deed.it)

I componenti di terze parti restano soggetti alle proprie licenze.

---

## ⚠️ Avvertenza

Prototipo dimostrativo realizzato durante un hackathon. Tutti i dati, le persone, i quartieri, le sedi e i locali sono **sintetici o di fantasia**. L'app non fornisce diagnosi né consigli medici: per qualsiasi dubbio rivolgersi al proprio medico, al farmacista o ai servizi del SSN. **In caso di emergenza chiamare il 112.**
