import SwiftUI

/// Icona rotonda del tipo di tavola.
struct EventIcon: View {
    let kind: EventKind
    var size = 52.0

    var body: some View {
        Image(systemName: kind.symbol)
            .font(.system(size: size * 0.42, weight: .semibold))
            .foregroundStyle(.white)
            .frame(width: size, height: size)
            .background(kind.color.gradient, in: .circle)
            .accessibilityHidden(true)
    }
}
