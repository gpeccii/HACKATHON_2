import SwiftUI

/// Chiedi a Tavola di telefonare: nome e numero del familiare.
struct CallSheet: View {
    @Environment(TavolaStore.self) private var store
    @Environment(\.dismiss) private var dismiss
    let eventID: String
    @State private var name = ""
    @State private var number = "+39"
    @State private var isSending = false
    @State private var isSent = false
    @State private var hasConsent = false

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Nome (es. nonna Maria)", text: $name)
                        .font(.title3)
                        .textContentType(.name)
                    TextField("Numero di telefono", text: $number)
                        .font(.title3)
                        .keyboardType(.phonePad)
                        .textContentType(.telephoneNumber)
                } footer: {
                    Text("Coperto dice subito di essere un assistente automatico. Si risponde a voce o con i tasti: 1 per sì, 2 per no. Se dice «non chiamatemi più», non la chiameremo più.")
                }
                Section {
                    Toggle(isOn: $hasConsent) {
                        Text("Gliel'ho chiesto e ha detto sì: è d'accordo a ricevere la chiamata")
                            .font(.headline)
                    }
                    .tint(Theme.ok)
                    .frame(minHeight: Theme.controlHeight)
                }
                if isSent {
                    Section {
                        Label("Sta squillando. Il posto comparirà sul tavolo appena dice sì.", systemImage: "phone.connection.fill")
                            .font(.title3.bold())
                            .foregroundStyle(Theme.ok)
                    }
                }
                if let error = store.lastError, !isSent {
                    Section {
                        Label(error, systemImage: "exclamationmark.triangle.fill")
                            .foregroundStyle(Theme.accent)
                    }
                }
                if !store.isOnline {
                    Section {
                        Label("Serve il collegamento al server di Coperto.", systemImage: "wifi.slash")
                    }
                }
            }
            .scrollContentBackground(.hidden)
            .background(Theme.cream)
            .navigationTitle("Coperto ti chiama")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(isSent ? "Fatto" : "Annulla", action: close)
                }
            }
            .safeAreaInset(edge: .bottom) {
                Button(action: send) {
                    BigButtonLabel(title: isSending ? "Chiamo…" : "Chiama adesso", systemImage: "phone.fill")
                }
                .buttonStyle(.borderedProminent)
                .buttonBorderShape(.capsule)
                .controlSize(.extraLarge)
                .tint(Theme.accent)
                .disabled(isSending || isSent || !hasConsent || !store.isOnline || number.filter(\.isNumber).count < 8)
                .padding()
            }
        }
    }

    private func send() {
        guard let event = store.event(eventID) else { return }
        isSending = true
        Task {
            let digits = number.filter { $0.isNumber || $0 == "+" }
            isSent = await store.requestCall(to: digits, name: name, event: event, consent: hasConsent)
            isSending = false
        }
    }

    private func close() {
        dismiss()
    }
}
