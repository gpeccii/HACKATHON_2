import SwiftUI

/// Barra di scrittura: campo grande e pulsante di invio. Per dettare si usa il microfono della tastiera.
struct ChatComposer: View {
    @Binding var text: String
    let isBusy: Bool
    let onSend: () -> Void

    var body: some View {
        HStack(spacing: 10) {
            TextField("Scrivi qui…", text: $text, axis: .vertical)
                .font(.title3)
                .lineLimit(1...4)
                .padding(.horizontal, 18)
                .padding(.vertical, 14)
                .background(.white, in: .rect(cornerRadius: 26))
                .submitLabel(.send)
                .onSubmit(onSend)
            Button("Invia", systemImage: "arrow.up", action: onSend)
                .labelStyle(.iconOnly)
                .font(.title2.bold())
                .foregroundStyle(.white)
                .frame(width: Theme.controlHeight, height: Theme.controlHeight)
                .background(Theme.accent, in: .circle)
                .disabled(isBusy || text.trimmingCharacters(in: .whitespaces).isEmpty)
        }
        .padding(.horizontal)
        .padding(.vertical, 10)
        .background(.bar)
    }
}
