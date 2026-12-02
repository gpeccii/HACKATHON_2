import SwiftUI

/// Segnaposto: sfondo dell'evento in un cerchio, con il bordo del colore del tipo.
struct MapPin: View {
    let event: TableEvent

    var body: some View {
        VStack(spacing: 2) {
            EventArtwork(kind: event.kind, isCompact: true)
                .frame(width: 54, height: 54)
                .clipShape(.circle)
                .overlay { Circle().strokeBorder(event.kind.color, lineWidth: 3) }
                .shadow(color: .black.opacity(0.25), radius: 6, y: 3)
            Image(systemName: "triangle.fill")
                .font(.caption2)
                .foregroundStyle(event.kind.color)
                .rotationEffect(.degrees(180))
                .offset(y: -4)
        }
        .frame(minWidth: 56, minHeight: 64)
    }
}
