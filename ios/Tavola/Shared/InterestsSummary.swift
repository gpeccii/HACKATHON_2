import SwiftUI

/// Cosa l'app ha capito dei tuoi gusti (trasparenza).
struct InterestsSummary: View {
    @Environment(TavolaStore.self) private var store

    var body: some View {
        let top = store.interests.sorted { $0.value > $1.value }.prefix(3)
        VStack(alignment: .leading, spacing: 8) {
            Text("Cosa ricordiamo")
                .font(.headline)
            HStack(spacing: 8) {
                ForEach(Array(top), id: \.key) { kind, _ in
                    Chip(text: Text(kind.label), systemImage: kind.symbol, tint: Theme.accent)
                }
            }
        }
        .card()
    }
}
