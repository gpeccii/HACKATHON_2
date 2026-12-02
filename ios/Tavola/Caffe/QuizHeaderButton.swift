import SwiftUI

/// Testata della domanda prima di rispondere: dice quanti punti dà e si tocca per ridurla o riaprirla.
struct QuizHeaderButton: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Binding var isExpanded: Bool

    var body: some View {
        Button(action: toggle) {
            HStack(spacing: 8) {
                ViewThatFits(in: .horizontal) {
                    HStack(spacing: 8) {
                        Chip(text: Text("La domanda di oggi"), tint: Theme.accent, filled: true)
                        Spacer(minLength: 0)
                        PointsBadge(points: PointsRule.quiz)
                    }
                    VStack(alignment: .leading, spacing: 8) {
                        Chip(text: Text("La domanda di oggi"), tint: Theme.accent, filled: true)
                        PointsBadge(points: PointsRule.quiz)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                .foregroundStyle(Theme.ink.opacity(0.7))
                Image(systemName: "chevron.down")
                    .font(.headline)
                    .rotationEffect(.degrees(isExpanded ? 180 : 0))
                    .accessibilityHidden(true)
            }
            .frame(maxWidth: .infinity, minHeight: 44)
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .accessibilityHint(Text(isExpanded ? "Riduce il quiz" : "Mostra la domanda"))
    }

    private func toggle() {
        withAnimation(reduceMotion ? nil : .snappy) {
            isExpanded.toggle()
        }
    }
}
