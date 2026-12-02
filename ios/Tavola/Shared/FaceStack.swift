import SwiftUI

/// Le facce (iniziali) di chi è già seduto al tavolo.
struct FaceStack: View {
    let names: [String]
    var size = 34.0

    var body: some View {
        HStack(spacing: -size * 0.3) {
            ForEach(names.prefix(5).enumerated(), id: \.offset) { index, name in
                Text(name.prefix(1))
                    .font(.system(size: size * 0.42, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
                    .frame(width: size, height: size)
                    .background(Self.palette[index % Self.palette.count], in: .circle)
                    .overlay { Circle().strokeBorder(.white, lineWidth: 2) }
            }
        }
        .accessibilityHidden(true)
    }

    private static let palette: [Color] = [
        Color(red: 0.93, green: 0.55, blue: 0.35), Color(red: 0.36, green: 0.55, blue: 0.80),
        Color(red: 0.45, green: 0.65, blue: 0.45), Color(red: 0.75, green: 0.45, blue: 0.65),
        Color(red: 0.85, green: 0.70, blue: 0.30),
    ]
}
