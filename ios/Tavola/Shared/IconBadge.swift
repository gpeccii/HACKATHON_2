import SwiftUI

/// Icona in una tessera colorata: stesso stile in tutte le schermate.
struct IconBadge: View {
    let symbol: String
    @ScaledMetric(relativeTo: .title3) private var side = 44.0

    var body: some View {
        Image(systemName: symbol)
            .symbolRenderingMode(.hierarchical)
            .font(.title3.bold())
            .foregroundStyle(Theme.accent)
            .frame(width: side, height: side)
            .background(Theme.accent.opacity(0.1), in: .rect(cornerRadius: 14))
            .accessibilityHidden(true)
    }
}
