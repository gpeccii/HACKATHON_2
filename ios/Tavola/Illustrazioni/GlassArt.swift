import SwiftUI

/// Bicchiere visto dall'alto.
struct GlassArt: View {
    let drink: Color

    var body: some View {
        ZStack {
            Circle().fill(.white.opacity(0.55)).shadow(color: .black.opacity(0.25), radius: 5, y: 4)
            Circle().fill(drink).padding(6)
            Circle().trim(from: 0.55, to: 0.75)
                .stroke(.white.opacity(0.6), style: StrokeStyle(lineWidth: 4, lineCap: .round)).padding(13)
        }
        .frame(width: 70, height: 70)
    }
}
