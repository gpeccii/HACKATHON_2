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

L'app ha **due schermate principali**, ognuna consultabile **su mappa** o **in elenco**:

| Schermata | Cosa contiene | Chi crea gli eventi |
|---|---|---|
| 🎟️ **Prevenzione** | Appuntamenti ASL con colazione o pasto insieme | Solo l'ASL |
| 🍝 **Eventi** | Eventi di comunità aperti a tutti | Comunità specifiche e cittadini, con validazione |

Ogni giorno c'è anche il **quiz di informazione** (vero o falso), e la partecipazione agli eventi fa guadagnare **punti**.

---

## 🎟️ Prevenzione

**Ogni posto al tavolo è un appuntamento.** L'ASL crea le **Mattine della Prevenzione** in sedi vicine (ad esempio le Case di Comunità): gli esami sono individuali e in sequenza, e dopo c'è una **colazione o un pasto insieme**.

> *"Ciao Maria, il tuo posto è giovedì 14 alle 9:00 alla Casa di Comunità di via Roma, a 6 minuti a piedi. Dopo, colazione insieme.
> Premi 1 per confermare, 2 per cambiare giorno, 3 per parlare con un operatore."*

**Tipi di eventi di prevenzione:**
- **screening oncologici:** mammella, cervice uterina, colon-retto;
- **giornate vaccinali** per gli over 65, solo su invito ufficiale dell'ASL;
- **prelievi del sangue**, solo per chi ha già la richiesta del medico. L'app non suggerisce analisi e non mostra né interpreta risultati;
- **donazione del sangue**, insieme alle associazioni di donatori.

**Gli stati di un posto:**

| Stato | Significato |
|---|---|
| 🟡 **Riservato** | Assegnato dall'ASL, in attesa di conferma |
| 🟢 **Confermato** | Appuntamento fissato |
| ⚪ **Libero** | Disponibile, viene offerto a chi non ha ancora un posto |

Il sistema **chiama, accompagna e richiama**: SMS, notifica, chiamata vocale sul telefono fisso e promemoria il giorno prima. Se una persona rinuncia o cambia giorno, il posto si libera e viene offerto a qualcun altro, così **nessuno slot va sprecato**.

---

## 🍝 Eventi

Cene, pranzi, camminate, pomeriggi a carte, laboratori di cucina: tavoli aperti a tutti, che tengono viva la comunità tra un appuntamento di prevenzione e l'altro. Quando arriva il tuo posto ASL, al tavolo trovi facce che conosci.

**Chi crea gli eventi:**
- **Comunità specifiche** (associazioni, parrocchie, centri anziani, Case di Comunità) pubblicano direttamente.
- **I cittadini propongono**, e un **amministratore valida** la proposta prima della pubblicazione.
- **Anche con una telefonata:** chi non usa lo smartphone propone l'evento a voce. L'AI lo trasforma in una scheda evento (titolo, data, posti, descrizione) che passa alla validazione dell'amministratore.

> *"Vorrei fare un pranzo con le mie polpette, domenica, per 6 persone."* → scheda evento → validazione → pubblicato.

La validazione umana protegge gli utenti più fragili da truffe e da finti eventi commerciali.

---

## ☕ Il quiz quotidiano

- **Una domanda al giorno**, vero o falso, su prevenzione, alimentazione, movimento e informazione sanitaria.
- Dopo la risposta, una **spiegazione breve con fonte ufficiale**.
- **Percentuale di risposte corrette per fascia d'età**, solo in forma aggregata:
  *"Oggi gli under 30 hanno risposto giusto al 58%, gli over 65 al 74%. I nonni vincono! 👵"*
- Per chi non usa lo smartphone, la domanda è disponibile al telefono (tasti 1 e 2) o si gioca al tavolo.

Un'app che usi ogni 3 anni la dimentichi. Una che ti offre il caffè ogni mattina, no.

---

## ⭐ Punti e colazioni gratuite

- **Partecipando agli eventi** (di prevenzione e di comunità) si guadagnano punti. Il punto va a **tutti quelli seduti al tavolo**, accompagnatori e volontari compresi, così non rivela chi ha fatto quale esame.
- **Con i punti si ottengono coupon per colazioni gratuite** offerte dai locali di quartiere aderenti.
- Nessun acquisto in app, nessuna pubblicità: i locali aderiscono come sostegno alla comunità. Nella demo i locali hanno **nomi di fantasia**.

---

## ♿ Accessibilità

- **Telefono fisso:** inviti, conferme, promemoria, quiz e proposte di eventi con chiamata vocale e tasti.
- **Persona di fiducia delegata:** un familiare o un vicino può ricevere gli avvisi e confermare per conto della persona, solo se autorizzato.
- **Interfaccia** con caratteri grandi, alto contrasto, poche scelte per schermata e lettura ad alta voce.
- **Mappa ed elenco:** chi si orienta meglio con la mappa la usa, chi preferisce una lista semplice ha l'elenco.
- **Linguaggio semplice e multilingua** per inviti e spiegazioni.

---

## 🤖 Intelligenza artificiale, con limiti chiari

L'AI qui non fa il medico. Fa il padrone di casa: accoglie, spiega, accompagna.

| Uso | Cosa fa |
|---|---|
| **Proposte di eventi al telefono** | Trasforma la proposta vocale di un cittadino in una scheda evento da validare |
| **Risposte durante la chiamata** | Risponde a domande **logistiche e generali** ("fa male?", "cosa porto?", "posso venire con mia figlia?") usando solo FAQ ufficiali |
| **Inviti semplici** | Riscrive gli inviti in linguaggio semplice, in altre lingue e in versione vocale |
| **Supporto alla validazione** | Segnala all'amministratore proposte con marchi, vendite, promesse di salute o dati personali |
| **Quiz** | Genera bozze di domande **solo da testi ufficiali**; ogni domanda viene rivista da una persona prima della pubblicazione |

**Protezioni:**
- per sintomi, dubbi personali, farmaci o vaccini: *"Questa è una domanda per il tuo medico o il farmacista."*;
- in emergenza: *"Chiama subito il 112."*;
- nessuna stima del rischio, nessuna interpretazione, nessuna profilazione dei singoli.

---

## 🔒 Privacy e dati

| Chi guarda | Cosa vede | Cosa non vede mai |
|---|---|---|
| **ASL** | Adesione percentuale per quartiere, riempimento delle mattine, andamento nel tempo | Nomi, persone singole, chi ha prenotato cosa |
| **Utente** | I posti al tavolo occupati o liberi, i nomi solo di chi ha scelto di farsi vedere | Gli esami degli altri, gli indirizzi |
| **Utente senza smartphone** | A voce: *"Siete già in 7, c'è un posto per te"* | Come sopra |

- **Visibilità a scelta:** invisibile (predefinito), visibile al mio tavolo, visibile nel quartiere.
- **Un posto occupato non rivela niente:** al tavolo siedono anche accompagnatori, volontari e ospiti, e la mattina può includere esami diversi.
- **Gli esiti degli esami non entrano mai nel sistema.** La prenotazione resta nei canali ufficiali (CUP); l'app gestisce il posto a tavola.
- **Soglia minima:** nessun dato aggregato mostrato sotto le 20 persone, comprese le percentuali del quiz per fascia d'età.

---

## ✅ Rispetto del regolamento

- **Non commerciale:** niente vendite, acquisti in app, pubblicità o raccolta dati a fini di marketing.
- **Senza marchi:** nessun nome di aziende, prodotti, farmaci, promotori o partner. Nella demo locali e sedi hanno nomi di fantasia.
- **Non diagnostico:** si basa solo sui criteri ufficiali di invito (età, sesso, zona). Nessuna stima del rischio individuale, nessuna interpretazione di sintomi o parametri.
- **Accanto al medico e al farmacista:** per ogni dubbio rimanda a loro o ai servizi del SSN; in emergenza al 112.
- **Nessun intervento su farmaci o vaccini:** si organizzano solo appuntamenti già previsti da inviti ufficiali o prescrizioni.
- **Dati aperti, aggregati o sintetici:** nessun dato sanitario reale.

---

## 🎬 La demo

Il **PC proiettato** mostra la vista ASL, il **telefono** è quello di Maria, i **telefoni della giuria** entrano con un QR code.

1. **La giuria entra dal QR code** e risponde al quiz del giorno. Le percentuali per fascia d'età compaiono dal vivo.
2. **Schermata Prevenzione:** sulla mappa c'è la Mattina della Prevenzione di giovedì, con i posti riservati in attesa di conferma. La giuria conferma il proprio posto e le tazzine si accendono.
3. **Resta il posto di Maria**, 72 anni, vive sola, senza smartphone. Parte la **chiamata simulata** sul telefono: premo 1 e il tavolo è completo.
4. **L'AI risponde** a "fa male?" e **si rifiuta** di rispondere a una domanda clinica, rimandando al medico.
5. **Schermata Eventi:** una proposta di pranzo fatta al telefono diventa una scheda evento, l'amministratore la valida e compare sulla mappa.
6. **Punti:** chi era al tavolo riceve i punti e sblocca un coupon colazione.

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
- **L'IA non decide da sola:** le prenotazioni le fa sempre il server. Nella telefonata i sì e i no netti sono riconosciuti da regole nel server; l'IA interpreta solo domande e frasi più lunghe. Nelle proposte di eventi prepara la bozza e dà un primo parere, poi decide una persona.
- **Chiamata veloce:** le frasi della telefonata sono generate prima di chiamare.
- **Appuntamenti ASL:** richiesta, conferma con orario e ambulatorio, email. Senza un server di posta configurato, l'email finisce nella casella dimostrativa.
- **Tavolo e illustrazioni** sono disegnati in SwiftUI, senza immagini esterne.
- **Accessibilità:** testo dinamico, VoiceOver e Riduci movimento.

**Dati e limiti del prototipo**

- Eventi, sedi e persone sono sintetici; le statistiche citate vengono da fonti ufficiali.
- Lo stato è in memoria: riavviando il server si azzera. Per un progetto pilota servono un database, l'accesso protetto alle pagine ASL e moderazione e il collegamento al CUP.
- Le chiavi dei servizi stanno solo in `.env`, escluso dal repository; `.env.example` elenca quelle necessarie.
- Librerie e servizi di terze parti restano soggetti alle rispettive licenze e condizioni d'uso.

---

## 🗺️ Sviluppi futuri

- Progetto pilota in un'ASL, partendo dai quartieri con l'adesione più bassa, misurando l'adesione prima e dopo.
- Integrazione con i sistemi di prenotazione regionali e con il Fascicolo Sanitario Elettronico.
- **Posto Sospeso:** regalare i propri punti per tenere un posto a una persona che vive sola, accompagnata da un volontario.
- **Grande Tavolata:** un obiettivo collettivo di quartiere che sblocca una festa in piazza per tutti.

---

## 📜 Licenze

- **Codice sorgente:** [Licenza MIT](LICENSE)
- **Documentazione, testi, grafiche e video:** [Creative Commons Attribuzione - Non commerciale 4.0 Internazionale (CC BY-NC 4.0)](https://creativecommons.org/licenses/by-nc/4.0/deed.it)

I componenti di terze parti restano soggetti alle proprie licenze.

---

## ⚠️ Avvertenza

Prototipo dimostrativo realizzato durante un hackathon. Tutti i dati, le persone, i quartieri, le sedi e i locali sono **sintetici o di fantasia**. L'app non fornisce diagnosi né consigli medici: per qualsiasi dubbio rivolgersi al proprio medico, al farmacista o ai servizi del SSN. **In caso di emergenza chiamare il 112.**
