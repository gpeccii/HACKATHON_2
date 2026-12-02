import SwiftUI

/// Insalata vista dall'alto: foglie e pomodorini.
struct SaladArt: View {
    var body: some View {
        ZStack {
            ForEach(0..<7, id: \.self) { leaf in
                Ellipse()
                    .fill(leaf.isMultiple(of: 2) ? ArtColor.leaf : ArtColor.leaf.mix(with: .white, by: 0.25))
                    .frame(width: 26, height: 40)
                    .offset(y: -18)
                    .rotationEffect(.degrees(Double(leaf) / 7 * 360))
            }
            ForEach(0..<3, id: \.self) { tomato in
                Circle().fill(ArtColor.tomato)
                    .overlay(alignment: .topLeading) { Circle().fill(.white.opacity(0.5)).frame(width: 5, height: 5).padding(4) }
                    .frame(width: 20, height: 20)
                    .offset(y: -15)
                    .rotationEffect(.degrees(Double(tomato) / 3 * 360 + 20))
            }
        }
    }
}
