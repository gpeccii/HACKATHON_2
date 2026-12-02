import SwiftUI

/// Cornetto visto dall'alto: spicchi dorati lungo un arco.
struct CroissantArt: View {
    var body: some View {
        ZStack {
            ForEach([-3, 3, -2, 2, -1, 1, 0], id: \.self) { slice in
                let angle = Double(slice) * 24 * .pi / 180
                Ellipse()
                    .fill(slice.isMultiple(of: 2) ? ArtColor.gold : ArtColor.gold.mix(with: ArtColor.crust, by: 0.25))
                    .strokeBorder(ArtColor.crust, lineWidth: 2)
                    .frame(width: 34 - Double(abs(slice)) * 3, height: 50 - Double(abs(slice)) * 9)
                    .rotationEffect(.radians(angle))
                    .offset(x: sin(angle) * 46, y: (1 - cos(angle)) * 46 - 14)
            }
        }
        .frame(width: 120, height: 80)
        .shadow(color: .black.opacity(0.25), radius: 4, y: 4)
    }
}
