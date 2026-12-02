import SwiftUI

/// Le missioni come badge da sbloccare.
struct StampCard: View {
    @Environment(TavolaStore.self) private var store

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text("Missioni")
                    .font(.title2.bold())
                Spacer()
                Text("\(store.missions.count(where: \.isDone)) di \(store.missions.count)")
                    .font(.headline)
                    .foregroundStyle(.secondary)
                    .monospacedDigit()
            }
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 140), spacing: 14, alignment: .top)], spacing: 18) {
                ForEach(store.missions) { mission in
                    StampView(mission: mission)
                }
            }
        }
        .card()
    }
}
