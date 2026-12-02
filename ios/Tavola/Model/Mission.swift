import Foundation

struct Mission: Identifiable, Equatable {
    let id: String
    let title: String
    let detail: String
    let symbol: String
    let points: Int
    var isDone: Bool
}
