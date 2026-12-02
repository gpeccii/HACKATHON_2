import SwiftUI

/// Chi è già seduto al tavolo, visto dall'alto come nel tavolo dell'evento. Figure decorative.
struct FaceStack: View {
    let count: Int
    let firstLook: Int
    var size = 32.0

    var body: some View {
        HStack(spacing: -size * 0.28) {
            ForEach(0..<min(count, 4), id: \.self) { index in
                SeatedPersonView(look: .guest(firstLook + index))
                    .scaleEffect(size / 108)
                    .frame(width: size, height: size)
                    .background(Theme.cream)
                    .clipShape(.circle)
                    .overlay { Circle().strokeBorder(.white, lineWidth: 2) }
            }
        }
        .accessibilityHidden(true)
    }
}
