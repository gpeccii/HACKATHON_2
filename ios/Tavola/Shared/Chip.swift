import SwiftUI

/// Etichetta a capsula. Sulle foto usa il vetro smerigliato.
struct Chip: View {
    let text: Text
    var systemImage: String?
    var tint = Color.primary
    var filled = false
    var onPhoto = false

    var body: some View {
        HStack(spacing: 6) {
            if let systemImage { Image(systemName: systemImage) }
            text
        }
        .font(.subheadline.bold())
        .padding(.horizontal, 12)
        .padding(.vertical, 7)
        .foregroundStyle(onPhoto ? .white : (filled ? .white : tint))
        .background {
            if onPhoto {
                Capsule().fill(.ultraThinMaterial).environment(\.colorScheme, .dark)
            } else {
                Capsule().fill(filled ? AnyShapeStyle(tint) : AnyShapeStyle(tint.opacity(0.12)))
            }
        }
    }
}
