import SwiftUI

/// Sfondo sfumato chiaro e caldo per le testate (mesh gradient). Decorativo.
struct MeshBackdrop: View {
    var tint: Color = Theme.accent

    var body: some View {
        MeshGradient(width: 3, height: 3, points: [
            [0, 0], [0.5, 0], [1, 0],
            [0, 0.5], [0.6, 0.45], [1, 0.5],
            [0, 1], [0.5, 1], [1, 1],
        ], colors: [
            tint.opacity(0.22), Color.orange.opacity(0.16), Color.pink.opacity(0.14),
            Color.yellow.opacity(0.12), .white, tint.opacity(0.10),
            .white, .white, .white,
        ])
        .accessibilityHidden(true)
    }
}
