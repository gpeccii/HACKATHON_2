import SwiftUI

/// Cosa si mangia e i punti: sulla stessa riga se ci stanno, altrimenti uno sotto l'altro.
struct MealPointsRow: View {
    let event: TableEvent
    let showsPoints: Bool

    var body: some View {
        ViewThatFits(in: .horizontal) {
            HStack(alignment: .firstTextBaseline, spacing: 10) {
                meal
                    .fixedSize()
                Spacer(minLength: 0)
                points
            }
            VStack(alignment: .leading, spacing: 4) {
                meal
                points
            }
        }
    }

    @ViewBuilder private var meal: some View {
        if let label = event.mealLabel {
            Label { Text(label) } icon: { Image(systemName: event.kind.mealSymbol) }
                .font(.headline)
                .foregroundStyle(EventPalette(kind: event.kind).accent)
        }
    }

    @ViewBuilder private var points: some View {
        if showsPoints {
            PointsBadge(points: PointsRule.booking)
                .foregroundStyle(.white.opacity(0.9))
        }
    }
}
