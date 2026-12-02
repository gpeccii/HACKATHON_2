import SwiftUI

/// Forchetta o coltello visti dall'alto.
struct CutleryArt: View {
    let isFork: Bool

    var body: some View {
        ZStack(alignment: .top) {
            Capsule().fill(ArtColor.steel).frame(width: 8, height: 104).offset(y: 26)
            if isFork {
                HStack(spacing: 4) {
                    ForEach(0..<3, id: \.self) { _ in
                        Capsule().fill(ArtColor.steel).frame(width: 5, height: 34)
                    }
                }
                UnevenRoundedRectangle(bottomLeadingRadius: 11, bottomTrailingRadius: 11)
                    .fill(ArtColor.steel).frame(width: 23, height: 18).offset(y: 24)
            } else {
                UnevenRoundedRectangle(topLeadingRadius: 12, bottomLeadingRadius: 4, topTrailingRadius: 2)
                    .fill(ArtColor.steel).frame(width: 14, height: 60)
            }
        }
        .frame(width: 24, height: 130, alignment: .top)
        .shadow(color: .black.opacity(0.22), radius: 2, y: 2)
    }
}
