import SwiftUI

/// Il tuo livello: più tavole e più proposte, più sali.
struct LevelCard: View {
    @Environment(TavolaStore.self) private var store

    var body: some View {
        let level = store.level
        HStack(spacing: 18) {
            ZStack {
                Circle()
                    .stroke(Color(.systemGray5), lineWidth: 12)
                Circle()
                    .trim(from: 0, to: level.progress(store.points))
                    .stroke(Theme.accent.gradient, style: StrokeStyle(lineWidth: 12, lineCap: .round))
                    .rotationEffect(.degrees(-90))
                Text("\(level.index + 1)")
                    .font(.system(size: 34, weight: .heavy, design: .rounded))
            }
            .padding(6)
            .frame(width: 96, height: 96)
            .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 4) {
                Text("Livello \(level.index + 1)")
                    .font(.subheadline.bold())
                    .foregroundStyle(.secondary)
                Text(level.name)
                    .font(.title2.bold())
                if let next = level.next {
                    Text("Ancora \(next - store.points) punti al prossimo livello")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                Text("Tavola +10 · Proposta +15 · Approvata +25 · Caffè +2")
                    .font(.caption.bold())
                    .foregroundStyle(Theme.accent)
            }
        }
        .card()
        .animation(.spring, value: store.points)
        .accessibilityElement(children: .combine)
    }
}
