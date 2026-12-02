import Foundation

struct ProposeResponse: Decodable {
    let reply: String
    let draft: ProposalDraft
    let ready: Bool
}
