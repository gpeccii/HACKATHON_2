import SwiftUI

/// Biscotto con gocce di cioccolato.
struct BiscuitArt: View {
    var body: some View {
        Circle()
            .fill(ArtColor.gold)
            .strokeBorder(ArtColor.crust, lineWidth: 2.5)
            .overlay {
                ForEach(0..<5, id: \.self) { chip in
                    Circle().fill(ArtColor.coffee).frame(width: 7, height: 7)
                        .offset(y: chip == 0 ? 0 : -13)
                        .rotationEffect(.degrees(Double(chip) * 90 + 25))
                }
            }
            .frame(width: 48, height: 48)
            .shadow(color: .black.opacity(0.25), radius: 3, y: 3)
    }
}
