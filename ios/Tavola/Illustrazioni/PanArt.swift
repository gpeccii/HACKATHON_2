import SwiftUI

/// Padella vista dall'alto con cinque verdure di colori diversi.
struct PanArt: View {
    private let foods = [ArtColor.tomato, ArtColor.orange, ArtColor.gold, ArtColor.leaf, Color(red: 0.47, green: 0.27, blue: 0.56)]

    var body: some View {
        ZStack {
            Capsule().fill(Color(red: 0.20, green: 0.20, blue: 0.22)).frame(width: 90, height: 20)
                .offset(x: 92)
            Circle().fill(Color(red: 0.24, green: 0.24, blue: 0.26)).frame(width: 138, height: 138)
                .shadow(color: .black.opacity(0.3), radius: 6, y: 5)
            Circle().fill(Color(red: 0.33, green: 0.33, blue: 0.36)).frame(width: 116, height: 116)
            ForEach(foods.indices, id: \.self) { index in
                Circle().fill(foods[index])
                    .overlay(alignment: .topLeading) { Circle().fill(.white.opacity(0.45)).frame(width: 8, height: 8).padding(7) }
                    .frame(width: 38, height: 38)
                    .offset(y: -33)
                    .rotationEffect(.degrees(Double(index) / 5 * 360))
            }
        }
        .frame(width: 138, height: 138)
        .rotationEffect(.degrees(-38))
    }
}
