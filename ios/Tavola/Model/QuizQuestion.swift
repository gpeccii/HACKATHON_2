import Foundation

/// La domanda del Caffè del Mattino, con spiegazione, fonte ufficiale e risultati aggregati.
struct QuizQuestion: Identifiable, Equatable {
    let id: String
    let text: String
    let options: [String]
    let correctIndex: Int
    let explanation: String
    let source: String
    let sourceURL: URL?
    /// Percentuale di risposte giuste per fascia d'età (solo dati aggregati).
    var correctByAge: [AgeGroup: Int]
    /// Percentuale di risposte giuste per quartiere (solo dati aggregati).
    var correctByNeighborhood: [String: Int]

    func with(correctByAge: [AgeGroup: Int], correctByNeighborhood: [String: Int]) -> QuizQuestion {
        var copy = self
        copy.correctByAge = correctByAge
        copy.correctByNeighborhood = correctByNeighborhood
        return copy
    }
}
