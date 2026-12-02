import SwiftUI

/// Quanti punti dà un'azione: testo piccolo, prende il colore da dove sta.
struct PointsBadge: View {
    let points: Int

    var body: some View {
        Text("+\(points) punti")
            .font(.footnote)
            .fixedSize()
    }
}
