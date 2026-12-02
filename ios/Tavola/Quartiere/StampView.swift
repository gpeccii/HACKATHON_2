import SwiftUI

/// Un badge: grigio finché la missione non è fatta, poi a colori.
struct StampView: View {
    let mission: Mission

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: mission.symbol)
                .font(.title)
                .foregroundStyle(mission.isDone ? .white : .secondary)
                .frame(width: 76, height: 76)
                .background(mission.isDone ? AnyShapeStyle(Theme.accent.gradient) : AnyShapeStyle(Color(.systemGray5)), in: .circle)
                .overlay(alignment: .bottomTrailing) {
                    if mission.isDone {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.title2)
                            .foregroundStyle(.white, Theme.ok)
                    }
                }
            Text(mission.title)
                .font(.headline)
                .multilineTextAlignment(.center)
            Text(mission.isDone ? "Fatto" : "+\(mission.points) punti")
                .font(.subheadline.bold())
                .foregroundStyle(mission.isDone ? Theme.ok : Theme.accent)
        }
        .frame(maxWidth: .infinity)
        .accessibilityElement(children: .combine)
        .accessibilityHint(Text(mission.detail))
    }
}
