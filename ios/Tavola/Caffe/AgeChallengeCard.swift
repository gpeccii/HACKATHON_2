import SwiftUI

/// La sfida tra generazioni: barre grandi, il vincitore in rosso pomodoro. Solo dati aggregati.
struct AgeChallengeCard: View {
    let question: QuizQuestion

    var body: some View {
        let rows = AgeGroup.allCases.map { ($0, question.correctByAge[$0] ?? 0) }
        let winner = rows.max { $0.1 < $1.1 }?.0
        VStack(alignment: .leading, spacing: 16) {
            Text(winner == .over65 ? "I nonni vincono! 👵" : "Sfida tra generazioni")
                .font(.menu(.title2))
            ForEach(rows, id: \.0) { group, value in
                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        Text(group.label).font(.title3.bold())
                        Spacer()
                        Text("\(value)%").font(.title3.bold()).monospacedDigit()
                    }
                    Capsule()
                        .fill(Theme.line.opacity(0.5))
                        .frame(height: 14)
                        .overlay(alignment: .leading) {
                            Capsule()
                                .fill(group == winner ? Theme.accent : Theme.ink.opacity(0.35))
                                .containerRelativeFrame(.horizontal) { width, _ in width * Double(value) / 100 }
                        }
                        .clipShape(.capsule)
                }
                .accessibilityElement(children: .combine)
            }
            Text("Risposte giuste di oggi. Nessuno vede le risposte dei singoli.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .card()
    }
}
