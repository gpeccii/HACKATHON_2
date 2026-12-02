import Foundation

/// Livelli: più tavole frequenti e proponi, più sali.
struct Level: Equatable {
    let index: Int
    let name: LocalizedStringResource
    let floor: Int
    let next: Int?

    static let all: [(Int, LocalizedStringResource)] = [
        (0, "Nuovo vicino"), (60, "Vicino di casa"), (140, "Amico del quartiere"), (260, "Anima del quartiere"), (450, "Leggenda di San Paolo"),
    ]

    static func forPoints(_ points: Int) -> Level {
        let index = all.lastIndex { points >= $0.0 } ?? 0
        return Level(index: index, name: all[index].1, floor: all[index].0, next: index + 1 < all.count ? all[index + 1].0 : nil)
    }

    func progress(_ points: Int) -> Double {
        guard let next else { return 1 }
        return Double(points - floor) / Double(next - floor)
    }
}
