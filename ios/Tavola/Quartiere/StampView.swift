import SwiftUI

/// Un badge: grigio finché la missione non è fatta, poi a colori.
struct StampView: View {
    let mission: Mission

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: "seal.fill")
                .font(.system(size: 78))
                .foregroundStyle(mission.isDone ? Theme.accent : Color.secondary.opacity(0.22))
                .overlay {
                    Image(systemName: mission.symbol)
                        .symbolRenderingMode(.hierarchical)
                        .font(.title.bold())
                        .foregroundStyle(mission.isDone ? Color.white : Color.secondary)
                }
                .accessibilityHidden(true)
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
