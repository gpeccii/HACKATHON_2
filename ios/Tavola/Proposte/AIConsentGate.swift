import SwiftUI

/// Senza consenso all'IA la chat non parte: si spiega perché e si può attivare (o chiamare).
struct AIConsentGate: View {
    @Binding var isOn: Bool

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                Image(systemName: "sparkles")
                    .font(.system(size: 40))
                    .foregroundStyle(Theme.accent)
                    .accessibilityHidden(true)
                Text("Proporre con l'assistente")
                    .font(.title.bold())
                Text("L'assistente usa un'intelligenza artificiale per aiutarti a scrivere la proposta. Leggerà quello che scrivi: niente dati sulla salute. Puoi spegnerlo quando vuoi.")
                    .font(.title3)
                Button(action: allow) {
                    BigButtonLabel(title: "Va bene, attiva l'assistente", systemImage: "checkmark")
                }
                .buttonStyle(.borderedProminent)
                .buttonBorderShape(.capsule)
                .controlSize(.extraLarge)
                .tint(Theme.accent)
                PhoneAlternative()
            }
            .padding()
        }
    }

    private func allow() {
        isOn = true
    }
}
