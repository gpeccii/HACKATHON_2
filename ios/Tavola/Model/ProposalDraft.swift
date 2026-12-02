import Foundation

/// La bozza di proposta che si compone durante la chat con l'assistente.
struct ProposalDraft: Codable, Equatable {
    var kind: String
    var title: String
    var dateISO: String
    var place: String
    var seats: Int
    var description: String

    var eventKind: EventKind? { EventKind(rawValue: kind) }

    var date: Date? {
        let iso = ISO8601DateFormatter()
        return iso.date(from: dateISO)
    }

    var asJSON: [String: Any] {
        ["kind": kind, "title": title, "dateISO": dateISO, "place": place, "seats": seats, "description": description]
    }
}
