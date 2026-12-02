import SwiftUI

/// Spaghetti al pomodoro visti dall'alto.
struct PastaArt: View {
    var body: some View {
        ZStack {
            Circle().fill(ArtColor.gold).frame(width: 74, height: 74)
            ForEach(0..<4, id: \.self) { ring in
                Circle()
                    .trim(from: 0, to: 0.86)
                    .stroke(ArtColor.crust.opacity(0.75), style: StrokeStyle(lineWidth: 2.5, lineCap: .round))
                    .frame(width: 66 - Double(ring) * 15, height: 66 - Double(ring) * 15)
                    .rotationEffect(.degrees(Double(ring) * 80))
            }
            Circle().fill(ArtColor.tomato).frame(width: 34, height: 34)
            ForEach(0..<2, id: \.self) { leaf in
                Ellipse().fill(ArtColor.leaf).frame(width: 12, height: 22)
                    .rotationEffect(.degrees(leaf == 0 ? -35 : 40)).offset(x: leaf == 0 ? -5 : 6)
            }
        }
    }
}
