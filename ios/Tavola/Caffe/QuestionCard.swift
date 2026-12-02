import SwiftUI

/// La domanda di oggi su una foto di caffè, risposte grandi, poi spiegazione e fonte.
struct QuestionCard: View {
    @Environment(TavolaStore.self) private var store
    let question: QuizQuestion

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            ZStack(alignment: .bottomLeading) {
                Image("tazza")
                    .resizable()
                    .scaledToFill()
                    .frame(height: 240)
                    .frame(maxWidth: .infinity)
                    .clipped()
                    .accessibilityHidden(true)
                LinearGradient(colors: [.clear, .black.opacity(0.85)], startPoint: .top, endPoint: .bottom)
                VStack(alignment: .leading, spacing: 8) {
                    Chip(text: Text("La domanda di oggi"), systemImage: "cup.and.saucer.fill", onPhoto: true)
                    Text(question.text)
                        .font(.title2.bold())
                        .foregroundStyle(.white)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(20)
            }
            .frame(height: 240)

            VStack(alignment: .leading, spacing: 12) {
                ForEach(question.options.indices, id: \.self) { index in
                    AnswerButton(question: question, index: index)
                }
                if store.hasAnsweredToday {
                    Text(question.explanation)
                        .font(.body)
                        .padding(.top, 6)
                    if let url = question.sourceURL {
                        Link(destination: url) {
                            Label("Fonte: \(question.source)", systemImage: "link")
                                .font(.subheadline.bold())
                        }
                        .tint(Theme.accent)
                    }
                }
            }
            .padding(20)
        }
        .background(Theme.paper)
        .clipShape(.rect(cornerRadius: Theme.cornerRadius))
        .sensoryFeedback(.success, trigger: store.hasAnsweredToday)
    }
}
