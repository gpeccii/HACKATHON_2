import SwiftUI

/// Barra verso il traguardo, con il segno della media italiana.
struct GoalBar: View {
    let goal: NeighborhoodGoal

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            ProportionBar(value: goal.progress, fill: AnyShapeStyle(Theme.accent.gradient), height: 18, mark: goal.national / goal.target)
            Text("Tacca nera: media italiana \(goal.national / 100, format: .percent.precision(.fractionLength(1)))")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .accessibilityHidden(true)
    }
}
