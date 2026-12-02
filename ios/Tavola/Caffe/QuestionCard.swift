import SwiftUI

/// La domanda di oggi in primo piano, riducibile in ogni momento. Dopo la risposta restano solo quella giusta e la spiegazione;
/// dopo la lettura si riduce a una riga, che si può riaprire.
struct QuestionCard: View {
    @Environment(TavolaStore.self) private var store
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    let question: QuizQuestion
    @Binding var isExpanded: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: Theme.spacing) {
            if store.hasAnsweredToday {
                QuizSummaryButton(question: question, isExpanded: $isExpanded)
                if isExpanded {
                    VStack(alignment: .leading, spacing: 12) {
                        Text(question.explanation)
                            .font(.body)
                        if let url = question.sourceURL {
                            Link(destination: url) {
                                Label("Fonte: \(question.source)", systemImage: "link")
                                    .font(.subheadline.bold())
                            }
                            .tint(Theme.accent)
                        }
                    }
                }
            } else {
                QuizHeaderButton(isExpanded: $isExpanded)
                if isExpanded {
                    Text(question.text)
                        .font(.menu(.title))
                        .foregroundStyle(Theme.ink)
                        .fixedSize(horizontal: false, vertical: true)
                        .accessibilityAddTraits(.isHeader)
                    VStack(alignment: .leading, spacing: 12) {
                        ForEach(question.options.indices, id: \.self) { index in
                            AnswerButton(question: question, index: index)
                        }
                    }
                }
            }
        }
        .card()
        .animation(reduceMotion ? nil : .snappy, value: store.hasAnsweredToday)
        .sensoryFeedback(.success, trigger: store.hasAnsweredToday)
    }
}
