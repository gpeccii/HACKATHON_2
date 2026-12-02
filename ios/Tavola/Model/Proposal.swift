import Foundation

/// Una proposta di evento di un cittadino, con il parere dell'IA e la decisione della Casa di Comunità.
struct Proposal: Decodable, Identifiable, Equatable {
    let id: String
    let by: String
    let via: String
    let kind: String
    let title: String
    let dateISO: String
    let place: String
    let seats: Int
    let description: String
    let status: String
    let review: ProposalReview?
    let note: String?

    var eventKind: EventKind? { EventKind(rawValue: kind) }
    var isDecided: Bool { status == "approvata" || status == "rifiutata" }
}
