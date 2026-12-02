import SwiftUI

/// Invio della proposta: chi la vede, cosa succede dopo.
struct SubmitBlock: View {
    let showName: Bool
    let firstName: String
    let isSending: Bool
    let onSubmit: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Label(showName && !firstName.isEmpty ? "Comparirà come proposta da \(firstName)" : "Comparirà come proposta da \"Un vicino\"", systemImage: "person.crop.circle")
                .font(.subheadline)
                .foregroundStyle(.secondary)
            Button(action: onSubmit) {
                BigButtonLabel(title: isSending ? "Invio…" : "Invia alla Casa di Comunità", systemImage: "paperplane.fill")
            }
            .buttonStyle(.borderedProminent)
            .buttonBorderShape(.capsule)
            .controlSize(.extraLarge)
            .tint(Theme.accent)
            .disabled(isSending)
            Text("L'IA dà un primo parere, poi decide una persona della Casa di Comunità.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
    }
}
