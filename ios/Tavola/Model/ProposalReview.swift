import Foundation

struct ProposalReview: Decodable, Equatable {
    let decision: String
    let reasons: [String]
    let suggestion: String

    var label: LocalizedStringResource {
        switch decision {
        case "consigliata": "L'IA la consiglia"
        case "sconsigliata": "L'IA la sconsiglia"
        default: "L'IA suggerisce qualche modifica"
        }
    }
}
