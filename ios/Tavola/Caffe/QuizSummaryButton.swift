import SwiftUI

/// Il quiz ridotto dopo la risposta: esito e risposta giusta in una riga, si tocca per rivederlo.
struct QuizSummaryButton: View {
    @Environment(TavolaStore.self) private var store
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    let question: QuizQuestion
    @Binding var isExpanded: Bool

    var body: some View {
        let isCorrect = store.todayAnswer == question.correctIndex
        Button(action: toggle) {
            HStack(spacing: 14) {
                Image(systemName: isCorrect ? "checkmark.circle.fill" : "xmark.circle.fill")
                    .font(.title)
                    .foregroundStyle(isCorrect ? Theme.ok : Theme.accent)
                    .accessibilityHidden(true)
                VStack(alignment: .leading, spacing: 2) {
                    Text(isCorrect ? "Risposta giusta!" : "Risposta sbagliata")
                        .font(.title3.bold())
                    Text(isCorrect ? "\(question.options[question.correctIndex])" : "Quella giusta: \(question.options[question.correctIndex])")
                        .font(.body)
                        .foregroundStyle(.secondary)
                }
                Spacer(minLength: 0)
                PointsBadge(points: PointsRule.quiz)
                    .foregroundStyle(Theme.ink.opacity(0.7))
                Image(systemName: "chevron.down")
                    .font(.headline)
                    .rotationEffect(.degrees(isExpanded ? 180 : 0))
                    .accessibilityHidden(true)
            }
            .frame(maxWidth: .infinity, minHeight: Theme.controlHeight)
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .accessibilityHint(Text(isExpanded ? "Riduce il quiz" : "Mostra la spiegazione e la fonte"))
    }

    private func toggle() {
        withAnimation(reduceMotion ? nil : .snappy) {
            isExpanded.toggle()
        }
    }
}
