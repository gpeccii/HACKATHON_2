import SwiftUI

/// Sfondo di un riquadro con testo: il disegno dell'evento, sfumato in basso per leggere il testo.
struct EventBackdrop: View {
    let kind: EventKind
    var fadeStart = UnitPoint.center

    var body: some View {
        EventArtwork(kind: kind)
            .overlay {
                LinearGradient(colors: [.clear, EventPalette(kind: kind).base.opacity(0.92)], startPoint: fadeStart, endPoint: .bottom)
            }
    }
}
