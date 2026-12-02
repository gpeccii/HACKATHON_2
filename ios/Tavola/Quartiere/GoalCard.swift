import SwiftUI

/// Una sfida collettiva: il quartiere contro la media italiana, verso la festa.
struct GoalCard: View {
    let goal: NeighborhoodGoal

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(goal.title)
                .font(.menu(.title3))
            HStack(alignment: .firstTextBaseline, spacing: 10) {
                Text(goal.current / 100, format: .percent.precision(.fractionLength(1)))
                    .font(.system(size: 44, weight: .bold, design: .rounded))
                    .foregroundStyle(Theme.accent)
                Text("su \(goal.target / 100, format: .percent.precision(.fractionLength(0)))")
                    .font(.title3)
                    .foregroundStyle(.secondary)
            }
            GoalBar(goal: goal)
            Label(goal.reward, systemImage: "party.popper.fill")
                .font(.body.bold())
            Text(goal.source)
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .card()
        .accessibilityElement(children: .combine)
    }
}
