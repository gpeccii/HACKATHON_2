import SwiftUI

/// Sentiero nel parco visto dall'alto, con alberi e passi.
struct WalkArt: View {
    private let trees: [(x: Double, y: Double, size: Double)] = [(-62, -44, 50), (-70, 30, 38), (64, 46, 52), (60, -30, 40), (-16, 70, 34)]

    var body: some View {
        ZStack {
            Circle().fill(Color(red: 0.60, green: 0.80, blue: 0.47)).frame(width: 190, height: 190)
            Capsule().fill(Color(red: 0.93, green: 0.86, blue: 0.70)).frame(width: 46, height: 230)
                .rotationEffect(.degrees(28))
            ForEach(0..<5, id: \.self) { step in
                Capsule().fill(ArtColor.coffee.opacity(0.75)).frame(width: 12, height: 22)
                    .offset(x: step.isMultiple(of: 2) ? -9 : 9, y: Double(step - 2) * 30)
                    .rotationEffect(.degrees(28))
            }
            ForEach(trees.indices, id: \.self) { index in
                Circle().fill(ArtColor.leaf)
                    .overlay { Circle().fill(.white.opacity(0.18)).padding(trees[index].size * 0.2).offset(x: -4, y: -4) }
                    .frame(width: trees[index].size, height: trees[index].size)
                    .shadow(color: .black.opacity(0.25), radius: 4, y: 4)
                    .offset(x: trees[index].x, y: trees[index].y)
            }
        }
        .frame(width: 190, height: 190)
        .clipShape(.circle)
    }
}
