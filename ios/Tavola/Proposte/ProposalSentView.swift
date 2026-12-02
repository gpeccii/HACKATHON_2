import SwiftUI

struct ProposalSentView: View {
    let onClose: () -> Void

    var body: some View {
        VStack(spacing: 18) {
            Spacer()
            Image(systemName: "paperplane.circle.fill")
                .font(.system(size: 80))
                .foregroundStyle(Theme.accent)
                .symbolEffect(.bounce, value: true)
                .accessibilityHidden(true)
            Text("Proposta inviata!")
                .font(.largeTitle.bold())
            Text("L'IA la sta guardando, poi la Casa di Comunità decide. Trovi lo stato in «Le mie proposte».")
                .font(.title3)
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
            Button(action: onClose) {
                BigButtonLabel(title: "Torna agli eventi")
            }
            .buttonStyle(.borderedProminent)
            .buttonBorderShape(.capsule)
            .controlSize(.extraLarge)
            .tint(Theme.accent)
            Spacer()
        }
        .padding()
    }
}
