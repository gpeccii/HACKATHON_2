import SwiftUI

/// Risposte giuste per quartiere (aggregate).
struct NeighborhoodQuizCard: View {
    @Environment(TavolaStore.self) private var store
    let question: QuizQuestion

    var body: some View {
        let rows = question.correctByNeighborhood.sorted { $0.value > $1.value }
        VStack(alignment: .leading, spacing: 12) {
            Text("I quartieri")
                .font(.menu(.title3))
            ForEach(rows.enumerated(), id: \.element.key) { index, row in
                HStack {
                    Text("\(index + 1).")
                        .font(.title3.bold())
                        .foregroundStyle(.secondary)
                        .frame(width: 30, alignment: .leading)
                    Text(row.key)
                        .font(.title3.weight(row.key == store.homeNeighborhood ? .bold : .regular))
                    Spacer()
                    Text("\(row.value)%")
                        .font(.title3.bold())
                        .monospacedDigit()
                }
                .foregroundStyle(row.key == store.homeNeighborhood ? Theme.accent : Theme.ink)
            }
        }
        .card()
    }
}
