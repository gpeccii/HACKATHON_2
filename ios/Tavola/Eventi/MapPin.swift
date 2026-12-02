import SwiftUI

/// Segnaposto: foto rotonda con bordo del colore del tipo, e icona del tipo.
struct MapPin: View {
    let event: TableEvent

    var body: some View {
        VStack(spacing: 2) {
            Image(event.photo)
                .resizable()
                .scaledToFill()
                .frame(width: 50, height: 50)
                .clipShape(.circle)
                .overlay { Circle().strokeBorder(event.kind.color, lineWidth: 4) }
                .overlay(alignment: .bottomTrailing) {
                    Image(systemName: event.kind.symbol)
                        .font(.caption.bold())
                        .foregroundStyle(.white)
                        .frame(width: 24, height: 24)
                        .background(event.kind.color, in: .circle)
                        .offset(x: 4, y: 4)
                }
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
