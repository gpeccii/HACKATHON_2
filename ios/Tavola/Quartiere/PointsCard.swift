import SwiftUI

/// I punti: non si spendono per sé, si regalano al quartiere.
struct PointsCard: View {
    @Environment(TavolaStore.self) private var store

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(alignment: .firstTextBaseline, spacing: 24) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(store.points, format: .number)
                        .font(.system(size: 52, weight: .bold, design: .rounded))
                        .contentTransition(.numericText())
                    Text("i tuoi punti")
                        .font(.subheadline.bold())
                        .foregroundStyle(.secondary)
                }
                VStack(alignment: .leading, spacing: 2) {
                    Text(store.donatedPoints, format: .number)
                        .font(.system(size: 52, weight: .bold, design: .rounded))
                        .foregroundStyle(Theme.ok)
                        .contentTransition(.numericText())
                    Text("regalati al quartiere")
                        .font(.subheadline.bold())
                        .foregroundStyle(.secondary)
                }
            }
            Text("Il punto di una tavola va a tutti quelli seduti, accompagnatori compresi: nessuno capisce chi ha fatto cosa.")
                .font(.body)
                .foregroundStyle(Theme.ink.opacity(0.7))
            Button(action: donate) {
                BigButtonLabel(title: "Regala 20 punti all'orto comune", systemImage: "leaf.fill")
            }
            .buttonStyle(.borderedProminent)
            .buttonBorderShape(.capsule)
            .controlSize(.extraLarge)
            .tint(Theme.ok)
            .disabled(store.points < 20)
        }
        .card()
        .animation(.default, value: store.points)
    }

    private func donate() {
        store.donate(20)
    }
}
