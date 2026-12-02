import SwiftUI

/// Barra verso il traguardo, con il segno della media italiana.
struct GoalBar: View {
    let goal: NeighborhoodGoal

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Capsule()
                .fill(Theme.line.opacity(0.6))
                .frame(height: 18)
                .overlay(alignment: .leading) {
                    Capsule()
                        .fill(Theme.accent.gradient)
                        .containerRelativeFrame(.horizontal) { width, _ in width * goal.progress }
                }
                .overlay(alignment: .leading) {
                    Rectangle()
                        .fill(Theme.ink)
                        .frame(width: 3, height: 28)
                        .containerRelativeFrame(.horizontal, alignment: .leading) { width, _ in width * min(1, goal.national / goal.target) }
                }
            Text("Tacca nera: media italiana \(goal.national / 100, format: .percent.precision(.fractionLength(1)))")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .accessibilityHidden(true)
    }
}
