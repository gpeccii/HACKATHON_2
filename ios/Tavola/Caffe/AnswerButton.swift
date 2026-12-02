import SwiftUI

/// Una risposta possibile: riga grande da toccare.
struct AnswerButton: View {
    @Environment(TavolaStore.self) private var store
    let question: QuizQuestion
    let index: Int

    var body: some View {
        Button(action: answer) {
            Text(question.options[index])
                .font(.title3.bold())
                .foregroundStyle(Theme.ink)
                .multilineTextAlignment(.leading)
                .padding(.horizontal, 18)
                .padding(.vertical, 10)
                .frame(maxWidth: .infinity, minHeight: Theme.controlHeight, alignment: .leading)
                .background(Theme.cream, in: .rect(cornerRadius: Theme.controlHeight / 2))
        }
        .buttonStyle(.plain)
    }

    private func answer() {
        store.answerToday(index)
    }
}
