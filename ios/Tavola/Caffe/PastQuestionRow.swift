import SwiftUI

struct PastQuestionRow: View {
    let question: QuizQuestion

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(question.text)
                .font(.menu(.title3))
            Label(question.options[question.correctIndex], systemImage: "checkmark.circle.fill")
                .font(.body.bold())
                .foregroundStyle(Theme.ok)
            Text(question.explanation)
                .font(.body)
                .foregroundStyle(.secondary)
            Text("Fonte: \(question.source)")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .card()
    }
}
