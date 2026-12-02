import Foundation

/// Un obiettivo collettivo del quartiere: si vince insieme, nessuno sa chi ha fatto cosa.
struct NeighborhoodGoal: Identifiable, Equatable {
    let id: String
    let title: String
    let metric: String
    var current: Double
    let target: Double
    let national: Double
    let reward: String
    let source: String

    var progress: Double { min(1, current / target) }
}
