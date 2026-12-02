import Foundation

/// Dati sintetici realistici per la demo (nessun dato reale di persone).
enum SampleData {
    private static func day(_ offset: Int, _ hour: Int, _ minute: Int = 0) -> Date {
        let calendar = Calendar(identifier: .gregorian)
        let start = calendar.startOfDay(for: .now)
        let base = calendar.date(byAdding: .day, value: offset, to: start) ?? start
        return calendar.date(bySettingHour: hour, minute: minute, second: 0, of: base) ?? base
    }

    static let events: [TableEvent] = [
        TableEvent(id: "mammo-sp", kind: .screeningMammella, title: "Mattina dello screening mammografico", date: day(2, 8, 30), place: "Casa di Comunità Garbatella", neighborhood: "San Paolo", host: "ASL e volontari del quartiere", seats: 24, taken: 17, breakfast: "Colazione al bar della Casa di Comunità: cornetto e cappuccino", requirement: .aslInvitation, note: "Per donne dai 50 ai 69 anni che hanno ricevuto la lettera. Puoi venire con un'amica nello stesso turno.", welcomesHosts: false, photo: "colazione", latitude: 41.8618, longitude: 12.4868),
        TableEvent(id: "hpv-sp", kind: .screeningCervice, title: "Screening della cervice, turno del sabato", date: day(4, 9, 0), place: "Consultorio di via Ostiense", neighborhood: "San Paolo", host: "ASL", seats: 16, taken: 6, breakfast: "Colazione in sala d'attesa con le volontarie", requirement: .aslInvitation, note: "Pap test dai 25 ai 29 anni, test HPV dai 30 ai 64. Solo su invito.", welcomesHosts: false, photo: "tazza", latitude: 41.8605, longitude: 12.4795),
        TableEvent(id: "colon-sp", kind: .screeningColon, title: "Caffè colon-retto", date: day(1, 10, 0), place: "Farmacia comunale di piazza Navigatori", neighborhood: "San Paolo", host: "ASL e farmacia comunale", seats: 40, taken: 21, breakfast: "Caffè offerto dal circolo anziani di fronte", requirement: .aslInvitation, note: "Dai 50 ai 69 anni, ogni due anni. Il kit si fa a casa: qui ti spiegano come.", welcomesHosts: false, photo: "cappuccino", latitude: 41.8555, longitude: 12.4905),
        TableEvent(id: "vax-65", kind: .vaccino, title: "Giornata vaccinale over 65", date: day(3, 9, 30), place: "Casa di Comunità Garbatella", neighborhood: "San Paolo", host: "ASL", seats: 60, taken: 38, breakfast: "Merenda dopo la vaccinazione con i ragazzi del servizio civile", requirement: .aslInvitation, note: "Solo con l'invito ufficiale della ASL.", welcomesHosts: false, photo: "tazza", latitude: 41.8634, longitude: 12.4896),
        TableEvent(id: "prelievo", kind: .prelievo, title: "Prelievi del mattino", date: day(3, 7, 30), place: "Punto prelievi di via Rosa Raimondi Garibaldi", neighborhood: "San Paolo", host: "ASL", seats: 30, taken: 27, breakfast: "Colazione dopo il digiuno, al tavolo con chi ha fatto il prelievo con te", requirement: .doctorRequest, note: "L'app organizza solo la mattina: non suggerisce analisi e non mostra né interpreta risultati. A digiuno dalla sera prima.", welcomesHosts: false, photo: "colazione", latitude: 41.859, longitude: 12.493),
        TableEvent(id: "dono", kind: .donazione, title: "Mattina del dono", date: day(5, 8, 0), place: "Unità mobile in piazza Damiano Sauli", neighborhood: "San Paolo", host: "Associazione di donatori del quartiere", seats: 20, taken: 9, breakfast: "Il ristoro dopo la donazione lo preparano gli over 65 del quartiere", requirement: .adultDonor, note: "I giovani donano, gli anziani accolgono: puoi prenotarti come chi accoglie.", welcomesHosts: true, photo: "cucina2", latitude: 41.863, longitude: 12.4835),
        TableEvent(id: "cena-par", kind: .cena, title: "Cena di quartiere", date: day(2, 20, 0), place: "Parrocchia di San Paolo, salone", neighborhood: "San Paolo", host: "Parrocchia e volontari", seats: 50, taken: 31, breakfast: nil, requirement: .none, note: "Ognuno porta un piatto. Tavoli misti tra generazioni.", welcomesHosts: false, photo: "tavolata", latitude: 41.8586, longitude: 12.477),
        TableEvent(id: "cammino", kind: .camminata, title: "Gruppo di cammino", date: day(1, 9, 30), place: "Partenza dal parco Schuster", neighborhood: "San Paolo", host: "Casa di Comunità", seats: 25, taken: 12, breakfast: nil, requirement: .none, note: "Passo tranquillo, 45 minuti, con un conduttore formato.", welcomesHosts: false, photo: "camminata", latitude: 41.8569, longitude: 12.479),
        TableEvent(id: "carte", kind: .carte, title: "Burraco del giovedì", date: day(3, 16, 0), place: "Centro anziani di via Ostiense", neighborhood: "San Paolo", host: "Centro anziani", seats: 16, taken: 11, breakfast: nil, requirement: .none, note: "Si insegna anche a chi non ha mai giocato.", welcomesHosts: false, photo: "carte", latitude: 41.864, longitude: 12.481),
        TableEvent(id: "cucina", kind: .cucina, title: "Laboratorio: cinque colori nel piatto", date: day(6, 11, 0), place: "Cucina della Casa di Comunità", neighborhood: "San Paolo", host: "Volontari e scuola alberghiera", seats: 14, taken: 8, breakfast: nil, requirement: .none, note: "Si cucina e si pranza insieme. Solo il 9% degli over 65 mangia 5 porzioni di frutta e verdura al giorno.", welcomesHosts: false, photo: "cucina", latitude: 41.8597, longitude: 12.4842),
        TableEvent(id: "pranzo", kind: .pranzo, title: "Pranzo della domenica", date: day(5, 12, 30), place: "Circolo di quartiere", neighborhood: "San Paolo", host: "Associazione di quartiere", seats: 40, taken: 26, breakfast: nil, requirement: .none, note: "Per chi la domenica pranzerebbe da solo.", welcomesHosts: false, photo: "cucina2", latitude: 41.8578, longitude: 12.485),
    ]

    static let todayQuestion = QuizQuestion(
        id: "colon",
        text: "Tra i 50 e i 69 anni, ogni quanto si fa lo screening del colon-retto?",
        options: ["Ogni anno", "Ogni due anni", "Ogni cinque anni", "Solo se ci sono disturbi"],
        correctIndex: 1,
        explanation: "Ogni due anni la ASL invita a fare gratis la ricerca del sangue occulto nelle feci: un piccolo kit da fare a casa. Serve proprio quando non ci sono disturbi, per trovare in tempo lesioni che si possono curare.",
        source: "Ministero della Salute e Osservatorio Nazionale Screening",
        sourceURL: URL(string: "https://www.osservatorionazionalescreening.it"),
        correctByAge: [.under30: 38, .from30to64: 61, .over65: 72],
        correctByNeighborhood: ["San Paolo": 63, "Garbatella": 58, "Ostiense": 55, "Testaccio": 60]
    )

    static let pastQuestions: [QuizQuestion] = [
        QuizQuestion(id: "mammo", text: "Ogni quanto è previsto lo screening mammografico tra i 50 e i 69 anni?", options: ["Ogni anno", "Ogni due anni", "Ogni cinque anni"], correctIndex: 1, explanation: "Lo screening mammografico organizzato invita le donne dai 50 ai 69 anni ogni due anni, gratuitamente. Nel 2025 ha aderito il 58,4% delle invitate.", source: "Osservatorio Nazionale Screening, 2025", sourceURL: URL(string: "https://www.quotidianosanita.it/studi-e-analisi/screening-oncologici-2025-pi-di-un-italiano-su-2-non-aderisce-migliora-la-mammografia-e-frena-lo-screening-cervicale-resta-il-divario-nord-sud/"), correctByAge: [.under30: 41, .from30to64: 63, .over65: 70], correctByNeighborhood: [:]),
        QuizQuestion(id: "hpv", text: "Dai 30 ai 64 anni, quale test si usa nello screening della cervice?", options: ["Pap test ogni anno", "Test HPV ogni cinque anni", "Nessun test"], correctIndex: 1, explanation: "Dai 25 ai 29 anni si fa il Pap test ogni tre anni; dai 30 ai 64 il test HPV ogni cinque. Nel 2025 ha aderito il 43,5% delle invitate.", source: "Osservatorio Nazionale Screening, 2025", sourceURL: nil, correctByAge: [.under30: 52, .from30to64: 47, .over65: 39], correctByNeighborhood: [:]),
    ]

    static let missions: [Mission] = [
        Mission(id: "porta-vicino", title: "Porta un vicino", detail: "Prenota una tavola insieme a qualcuno del palazzo.", symbol: "person.2.fill", points: 15, isDone: false),
        Mission(id: "accompagna", title: "Accompagna qualcuno", detail: "Fai compagnia a chi va a uno screening o a un prelievo.", symbol: "figure.2.and.child.holdinghands", points: 20, isDone: false),
        Mission(id: "accogli", title: "Accogli chi dona", detail: "Prepara la colazione per i ragazzi della Mattina del dono.", symbol: "cup.and.saucer.fill", points: 20, isDone: false),
        Mission(id: "caffe7", title: "Sette caffè di fila", detail: "Rispondi al Caffè del Mattino per una settimana.", symbol: "flame.fill", points: 10, isDone: false),
    ]

    static let goals: [NeighborhoodGoal] = [
        NeighborhoodGoal(id: "mammografia", title: "San Paolo al 60% di mammografie", metric: "adesione allo screening mammografico", current: 54.2, target: 60, national: 58.4, reward: "Se ci arriviamo, la festa in piazza di giugno la offre il Municipio.", source: "Dato nazionale: Osservatorio Nazionale Screening 2025. Dato di quartiere: sintetico."),
        NeighborhoodGoal(id: "cervice", title: "Più donne allo screening della cervice", metric: "adesione allo screening cervicale", current: 41.0, target: 50, national: 43.5, reward: "Ogni 5 punti in più, un nuovo turno del sabato con colazione.", source: "Dato nazionale: Osservatorio Nazionale Screening 2025. Dato di quartiere: sintetico."),
    ]

    static let neighborhoods: [Neighborhood] = [
        Neighborhood(id: "sp", name: "San Paolo", points: 4_310),
        Neighborhood(id: "gb", name: "Garbatella", points: 4_620),
        Neighborhood(id: "os", name: "Ostiense", points: 3_180),
        Neighborhood(id: "ts", name: "Testaccio", points: 3_940),
    ]
}
