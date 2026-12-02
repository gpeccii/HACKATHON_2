import SwiftUI

/// Una risposta: riga grande, con giusto o sbagliato mostrato anche con un simbolo.
struct AnswerButton: View {
    @Environment(TavolaStore.self) private var store
    let question: QuizQuestion
    let index: Int

    var body: some View {
        let answered = store.todayAnswer
        let isCorrect = index == question.correctIndex
        let isChosen = answered == index
        let tint: Color = answered == nil ? .primary : (isCorrect ? Theme.ok : (isChosen ? Theme.accent : .secondary))
        Button(action: answer) {
            HStack(spacing: 14) {
                Text(question.options[index])
                    .font(.title3.bold())
                Spacer()
                if answered != nil, isCorrect {
                    Image(systemName: "checkmark.circle.fill").font(.title2)
                } else if isChosen {
                    Image(systemName: "xmark.circle.fill").font(.title2)
                }
            }
            .foregroundStyle(tint)
            .padding(.horizontal, 18)
            .frame(maxWidth: .infinity, minHeight: Theme.controlHeight)
            .background(answered != nil && isCorrect ? Theme.ok.opacity(0.12) : Theme.cream, in: .capsule)
        }
        .buttonStyle(.plain)
        .accessibilityValue(Text(answered == nil ? "" : (isCorrect ? "Risposta giusta" : (isChosen ? "La tua risposta, sbagliata" : ""))))
    }

    private func answer() {
        store.answerToday(index)
    }
}
