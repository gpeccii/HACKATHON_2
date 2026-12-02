import SwiftUI

/// Piatto visto dall'alto, con o senza posate e con qualcosa dentro.
struct PlateArt<Food: View>: View {
    var hasCutlery = true
    @ViewBuilder let food: Food

    var body: some View {
        HStack(spacing: 8) {
            if hasCutlery { CutleryArt(isFork: true) }
            ZStack {
                Circle().fill(ArtColor.porcelain).shadow(color: .black.opacity(0.25), radius: 6, y: 5)
                Circle().strokeBorder(ArtColor.rim, lineWidth: 2).padding(16)
                food
            }
            .frame(width: hasCutlery ? 126 : 156, height: hasCutlery ? 126 : 156)
            if hasCutlery { CutleryArt(isFork: false) }
        }
        .frame(width: 200, height: 160)
    }
}
