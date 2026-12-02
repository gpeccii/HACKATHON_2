import Foundation
import Observation

/// Stato dell'app. Se il server è raggiungibile si sincronizza in tempo reale
/// (prenotazioni al telefono, in chat, dal palco, proposte); altrimenti usa i dati sintetici locali.
@Observable
final class TavolaStore {
    enum Connection: Equatable { case connecting, online, offline }

    private(set) var events = SampleData.events
    private(set) var bookings: [Booking] = []
    private(set) var missions = SampleData.missions
    private(set) var goals = SampleData.goals
    private(set) var neighborhoods = SampleData.neighborhoods
    private(set) var todayQuestion = SampleData.todayQuestion
    let pastQuestions = SampleData.pastQuestions
    let homeNeighborhood = "San Paolo"
    private(set) var points = 40
    private(set) var donatedPoints = 0
    private(set) var todayAnswer: Int?
    private(set) var connection = Connection.connecting
    private(set) var lastError: String?

    // Proposte e chat con l'assistente
    private(set) var proposals: [Proposal] = []
    private(set) var chat: [ChatMessage] = []
    private(set) var draft: ProposalDraft?
    private(set) var draftReady = false
    private(set) var isThinking = false

    /// Interessi (solo con consenso, solo eventi di comunità, solo sul telefono).
    private(set) var interests: [EventKind: Int] = [:]

    @ObservationIgnored private var baseURL: URL?
    @ObservationIgnored private let decoder = JSONDecoder()
    @ObservationIgnored private var myBookingIDs: Set<String> = []
    @ObservationIgnored private var myProposalIDs: Set<String> = []
    @ObservationIgnored private var knownStatuses: [String: String] = [:]
    @ObservationIgnored private var knownBookingStatuses: [String: String] = [:]
    @ObservationIgnored private var knownEventIDs: Set<String> = []
    @ObservationIgnored private var chatSession = UUID().uuidString
    private static let interestsKey = "interests.counts"

    init() {
        if ConsentKey.isGranted(ConsentKey.interests),
           let data = UserDefaults.standard.data(forKey: Self.interestsKey),
           let saved = try? JSONDecoder().decode([String: Int].self, from: data) {
            interests = Dictionary(uniqueKeysWithValues: saved.compactMap { key, value in EventKind(rawValue: key).map { ($0, value) } })
        }
        knownEventIDs = Set(events.map(\.id))
    }

    var hasAnsweredToday: Bool { todayAnswer != nil }
    var isOnline: Bool { connection == .online }
    var level: Level { Level.forPoints(points) }

    var upcomingEvents: [TableEvent] { events.sorted { $0.date < $1.date } }
    func event(_ id: String) -> TableEvent? { events.first { $0.id == id } }
    func booking(for event: TableEvent) -> Booking? { bookings.first { $0.eventID == event.id && myBookingIDs.contains($0.id) } }
    var myBookings: [Booking] { bookings.filter { myBookingIDs.contains($0.id) } }
    var myProposals: [Proposal] { proposals.filter { myProposalIDs.contains($0.id) } }

    /// Il prossimo posto prenotato (per la schermata Oggi).
    var nextBooking: (event: TableEvent, booking: Booking)? {
        myBookings.compactMap { booking in event(booking.eventID).map { (event: $0, booking: booking) } }
            .filter { $0.event.date > .now.addingTimeInterval(-3600) }
            .min { $0.event.date < $1.event.date }
    }

    /// "Per te": eventi di comunità ordinati per interesse. Vuoto senza consenso o senza dati.
    var forYou: [TableEvent] {
        guard ConsentKey.isGranted(ConsentKey.interests), !interests.isEmpty else { return [] }
        return upcomingEvents
            .filter { !$0.kind.isPrevention && (interests[$0.kind] ?? 0) > 0 && booking(for: $0) == nil }
            .sorted { (interests[$0.kind] ?? 0) > (interests[$1.kind] ?? 0) }
    }

    // MARK: - Collegamento al server

    func run(address: String) async {
        guard let base = URL(string: address), var components = URLComponents(url: base, resolvingAgainstBaseURL: false) else { return }
        baseURL = base
        components.scheme = base.scheme == "https" ? "wss" : "ws"
        components.path = "/ws"
        guard let socketURL = components.url else { return }
        while !Task.isCancelled {
            connection = .connecting
            let task = URLSession.shared.webSocketTask(with: socketURL)
            task.resume()
            do {
                while !Task.isCancelled {
                    let message = try await task.receive()
                    if case .string(let text) = message,
                       let envelope = try? decoder.decode(Envelope.self, from: Data(text.utf8)),
                       envelope.type == "state", let state = envelope.state {
                        apply(state)
                        connection = .online
                    }
                }
            } catch {
                connection = .offline
            }
            task.cancel(with: .goingAway, reason: nil)
            try? await Task.sleep(for: .seconds(3))
        }
    }

    private func apply(_ state: ServerState) {
        let iso = ISO8601DateFormatter()
        iso.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        events = state.events.compactMap { e in
            guard let kind = EventKind(rawValue: e.kind), let date = iso.date(from: e.date) else { return nil }
            return TableEvent(id: e.id, kind: kind, title: e.title, date: date, place: e.place, neighborhood: homeNeighborhood, host: e.host, seats: e.seats, taken: e.taken, breakfast: e.breakfast, requirement: Requirement(serverValue: e.requirement), note: e.note, welcomesHosts: e.welcomesHosts, photo: e.photo, latitude: e.lat ?? 41.859, longitude: e.lon ?? 12.483)
        }
        bookings = state.bookings.map {
            Booking(id: $0.id, eventID: $0.eventId, code: $0.code, companions: $0.companions, role: $0.role == "welcomer" ? .welcomer : .guest, via: $0.via,
                    status: $0.status ?? "confermato", slot: $0.slot.flatMap { iso.date(from: $0) }, room: $0.room)
        }
        points = state.points
        donatedPoints = state.donated
        for index in neighborhoods.indices {
            if let value = state.neighborhoods[neighborhoods[index].name] { neighborhoods[index].points = value }
        }
        if let index = goals.firstIndex(where: { $0.id == "mammografia" }) { goals[index].current = state.goal.current }
        var byAge: [AgeGroup: Int] = [:]
        for group in AgeGroup.allCases { byAge[group] = state.quiz.age[group.rawValue] }
        todayQuestion = todayQuestion.with(correctByAge: byAge, correctByNeighborhood: state.quiz.neighborhood)
        proposals = state.proposals ?? []
        notifyChanges()
    }

    /// Notifiche per conferme ASL, esito delle proposte e nuovi eventi "per te".
    private func notifyChanges() {
        for booking in myBookings {
            if knownBookingStatuses[booking.id] == "richiesta", booking.status == "confermato", let event = event(booking.eventID) {
                let when = (booking.slot ?? event.date).formatted(.dateTime.weekday(.wide).day().month(.wide).hour().minute())
                Notifier.now("asl-\(booking.id)", title: "La ASL ha confermato ✅", body: "\(event.title): \(when)\(booking.room.map { ", \($0)" } ?? ""). Trovi i dettagli anche nella email.")
                Notifier.remind(event, at: booking.slot)
            }
            knownBookingStatuses[booking.id] = booking.status
        }
        for proposal in proposals where myProposalIDs.contains(proposal.id) {
            if proposal.isDecided, knownStatuses[proposal.id] != proposal.status {
                Notifier.now("proposta-\(proposal.id)", title: proposal.status == "approvata" ? "La tua proposta è pubblica 🎉" : "Sulla tua proposta",
                             body: proposal.status == "approvata" ? "«\(proposal.title)» è nell'app: i vicini possono prenotare un posto." : "«\(proposal.title)» per ora non è stata approvata. Puoi proporne un'altra.")
            }
            knownStatuses[proposal.id] = proposal.status
        }
        for event in events where !knownEventIDs.contains(event.id) {
            knownEventIDs.insert(event.id)
            if ConsentKey.isGranted(ConsentKey.interests), (interests[event.kind] ?? 0) > 0 {
                Notifier.now("pertte-\(event.id)", title: "Per te: \(String(localized: event.kind.label))", body: "\(event.title), \(event.date.formatted(.dateTime.weekday(.wide).hour().minute())). C'è posto!")
            }
        }
    }

    private func post<Response: Decodable>(_ path: String, _ body: [String: Any], as type: Response.Type) async -> Response? {
        guard let url = baseURL?.appending(path: path), isOnline,
              let data = try? JSONSerialization.data(withJSONObject: body) else { return nil }
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = data
        do {
            let (result, _) = try await URLSession.shared.data(for: request)
            if let failure = try? decoder.decode(ServerError.self, from: result) {
                lastError = failure.error
                return nil
            }
            return try decoder.decode(Response.self, from: result)
        } catch {
            lastError = error.localizedDescription
            return nil
        }
    }

    // MARK: - Interessi

    /// Registra un interesse solo con consenso e solo per gli eventi di comunità (mai la prevenzione).
    func track(_ kind: EventKind, weight: Int) {
        guard ConsentKey.isGranted(ConsentKey.interests), !kind.isPrevention else { return }
        interests[kind, default: 0] += weight
        let raw = Dictionary(uniqueKeysWithValues: interests.map { ($0.key.rawValue, $0.value) })
        UserDefaults.standard.set(try? JSONEncoder().encode(raw), forKey: Self.interestsKey)
    }

    func clearInterests() {
        interests = [:]
        UserDefaults.standard.removeObject(forKey: Self.interestsKey)
    }

    // MARK: - Prenotazioni e telefonate

    /// Prenota. Per la prevenzione è una richiesta di appuntamento alla ASL, con email per la conferma.
    @discardableResult
    func book(_ event: TableEvent, companions: [String], role: BookingRole, email: String? = nil, emailConsent: Bool = false) async -> Bool {
        lastError = nil
        if isOnline {
            var body: [String: Any] = ["eventId": event.id, "who": "Dall'app", "companions": companions, "role": role == .welcomer ? "welcomer" : "guest"]
            if let email { body["email"] = email; body["emailConsent"] = emailConsent }
            guard let booking = await post("/api/book", body, as: ServerBooking.self) else { return false }
            myBookingIDs.insert(booking.id)
            knownBookingStatuses[booking.id] = booking.status ?? "confermato"
            if !bookings.contains(where: { $0.id == booking.id }) {
                bookings.append(Booking(id: booking.id, eventID: booking.eventId, code: booking.code, companions: booking.companions, role: role, status: booking.status ?? "confermato"))
            }
        } else {
            bookLocally(event, companions: companions, role: role)
        }
        track(event.kind, weight: 3)
        if !event.kind.isPrevention { Notifier.remind(event) }
        if !companions.isEmpty { complete("porta-vicino") }
        if role == .welcomer { complete("accogli") }
        return true
    }

    private func bookLocally(_ event: TableEvent, companions: [String], role: BookingRole) {
        guard let index = events.firstIndex(where: { $0.id == event.id }), events[index].freeSeats >= 1 + companions.count else { return }
        events[index].taken += 1 + companions.count
        let id = UUID().uuidString
        let code = "TV-" + String(event.id.uppercased().prefix(3)) + "-" + String(Int.random(in: 1000...9999))
        bookings.append(Booking(id: id, eventID: event.id, code: code, companions: companions, role: role, status: event.kind.isPrevention ? "richiesta" : "confermato"))
        myBookingIDs.insert(id)
        points += 10
    }

    /// "Salute! ti chiama": telefona a un familiare che ha dato il suo consenso.
    func requestCall(to number: String, name: String, event: TableEvent, consent: Bool) async -> Bool {
        lastError = nil
        return await post("/api/call", ["to": number, "name": name, "eventId": event.id, "consent": consent], as: CallResult.self) != nil
    }

    // MARK: - Chat per proporre un evento

    func sendChat(_ text: String) async {
        let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        chat.append(ChatMessage(role: .user, text: trimmed))
        guard isOnline else {
            chat.append(ChatMessage(role: .assistant, text: "Per proporre un evento serve la connessione al servizio del quartiere. Riprova tra poco."))
            return
        }
        isThinking = true
        defer { isThinking = false }
        if let response = await post("/api/propose/chat", ["session": chatSession, "text": trimmed], as: ProposeResponse.self) {
            chat.append(ChatMessage(role: .assistant, text: response.reply))
            if response.draft.kind != "nessuno" { draft = response.draft }
            draftReady = response.ready
            if let kind = response.draft.eventKind { track(kind, weight: 1) }
        } else {
            chat.append(ChatMessage(role: .assistant, text: "Scusa, non sono riuscito a rispondere. Riprova?"))
        }
    }

    func submitProposal(showName: Bool, firstName: String) async -> Bool {
        guard let draft, draftReady else { return false }
        let by = showName && !firstName.trimmingCharacters(in: .whitespaces).isEmpty ? firstName.trimmingCharacters(in: .whitespaces) : "Un vicino"
        guard let proposal = await post("/api/proposals", ["draft": draft.asJSON, "by": by, "via": "app", "session": chatSession], as: Proposal.self) else { return false }
        myProposalIDs.insert(proposal.id)
        knownStatuses[proposal.id] = proposal.status
        if let kind = draft.eventKind { track(kind, weight: 3) }
        resetChat()
        return true
    }

    func resetChat() {
        chat = []
        draft = nil
        draftReady = false
        chatSession = UUID().uuidString
    }

    // MARK: - Caffè, missioni, punti

    func answerToday(_ index: Int) {
        guard todayAnswer == nil else { return }
        todayAnswer = index
        if isOnline {
            Task { _ = await post("/api/answer", ["index": index, "ageGroup": "over65", "neighborhood": homeNeighborhood], as: AnswerResult.self) }
        } else {
            points += 2
        }
    }

    func complete(_ missionID: String) {
        guard let index = missions.firstIndex(where: { $0.id == missionID }), !missions[index].isDone else { return }
        missions[index].isDone = true
        if !isOnline { points += missions[index].points }
    }

    func donate(_ amount: Int) {
        guard amount > 0, points >= amount else { return }
        if isOnline {
            Task { _ = await post("/api/donate", ["amount": amount], as: OKResult.self) }
        } else {
            points -= amount
            donatedPoints += amount
        }
    }
}

private struct ServerError: Decodable { let error: String }
private struct CallResult: Decodable { let callId: String }
private struct AnswerResult: Decodable { let correct: Bool }
private struct OKResult: Decodable { let ok: Bool }
