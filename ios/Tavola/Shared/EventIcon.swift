import SwiftUI

/// Icona rotonda del tipo di evento.
struct EventIcon: View {
    let kind: EventKind
    var size = 52.0

    var body: some View {
        EventArtwork(kind: kind, isCompact: true)
            .frame(width: size, height: size)
            .clipShape(.circle)
    }
}
