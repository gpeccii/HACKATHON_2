import SwiftUI

/// Per chi non usa lo smartphone: un familiare chiede a Tavola di telefonare.
struct CallRelativeCard: View {
    let action: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Label { Text("Coperto ti chiama") } icon: { IconBadge(symbol: "phone.arrow.up.right.fill") }
                .font(.menu(.title3))
                .foregroundStyle(Theme.ink)
            Text("Tua nonna non usa lo smartphone? Coperto le telefona (con il suo consenso), le racconta la tavola e prenota il posto a voce. Il biglietto arriva per SMS.")
                .font(.body)
                .foregroundStyle(Theme.ink.opacity(0.75))
            Button(action: action) {
                BigButtonLabel(title: "Fai chiamare un familiare", systemImage: "phone.fill")
            }
            .buttonStyle(.bordered)
            .buttonBorderShape(.capsule)
            .controlSize(.extraLarge)
            .tint(Theme.ink)
        }
        .card()
    }
}
