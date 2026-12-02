import SwiftUI

/// Sfondo di un evento: una tavola vista dall'alto con quello che si trova, nei colori del tipo di evento.
struct EventArtwork: View {
    let kind: EventKind
    /// Miniature: tavola al centro, senza decorazioni.
    var isCompact = false

    var body: some View {
        let palette = EventPalette(kind: kind)
        GeometryReader { proxy in
            let side = min(proxy.size.width, proxy.size.height)
            let table = side * (isCompact ? 0.92 : 0.56)
            let center = isCompact
                ? CGPoint(x: proxy.size.width / 2, y: proxy.size.height / 2)
                : CGPoint(x: proxy.size.width - side * 0.29, y: side * 0.3)
            ZStack {
                palette.base
                if !isCompact {
                    // Un'altra tavola che esce dal bordo: dà profondità senza riempire lo spazio del testo.
                    Circle()
                        .strokeBorder(palette.mid, lineWidth: side * 0.16)
                        .frame(width: side * 1.1, height: side * 1.1)
                        .position(x: side * 0.02, y: proxy.size.height)
                    ForEach(0..<14, id: \.self) { seat in
                        Circle()
                            .fill(palette.accent.opacity(0.2))
                            .frame(width: side * 0.06, height: side * 0.06)
                            .offset(y: -table * 0.62)
                            .rotationEffect(.degrees(Double(seat) / 14 * 360))
                            .position(center)
                    }
                }
                Circle()
                    .fill(palette.mid)
                    .frame(width: table, height: table)
                    .position(center)
                EventIllustration(kind: kind, size: table * 0.88)
                    .position(center)
            }
        }
        .clipped()
        .accessibilityHidden(true)
    }
}
