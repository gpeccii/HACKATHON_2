import Foundation

struct Envelope: Decodable {
    let type: String
    let state: ServerState?
}
