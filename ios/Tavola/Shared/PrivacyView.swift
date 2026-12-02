import SwiftUI

/// Privacy e consensi: rivedere e revocare tutto, in ogni momento.
struct PrivacyView: View {
    @Environment(TavolaStore.self) private var store
    @Environment(\.dismiss) private var dismiss
    @AppStorage(ConsentKey.ai) private var ai = false
    @AppStorage(ConsentKey.interests) private var interests = false
    @AppStorage(ConsentKey.showName) private var showName = false
    @AppStorage(ConsentKey.firstName) private var firstName = ""
    @AppStorage(ConsentKey.service) private var acceptedService = true
    @State private var notifications = Notifier.isAllowed
    @AppStorage("serverAddress") private var serverAddress = TavolaServer.defaultAddress

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    ConsentRow(isOn: $ai, symbol: "sparkles", title: "Assistente IA", detail: "Per proporre eventi in chat. Non scrivere dati sulla salute.")
                    ConsentRow(isOn: $interests, symbol: "heart.text.square.fill", title: "Suggerimenti \"Per te\"", detail: "Solo sul telefono, solo eventi di comunità. Se lo spegni, cancelliamo quello che avevamo ricordato.")
                    if interests, !store.interests.isEmpty {
                        InterestsSummary()
                    }
                    ConsentRow(isOn: $showName, symbol: "person.text.rectangle.fill", title: "Il mio nome sulle proposte", detail: "Altrimenti compari come \"Un vicino\".")
                    if showName {
                        TextField("Il tuo nome di battesimo", text: $firstName)
                            .font(.title3)
                            .textContentType(.givenName)
                            .padding(18)
                            .background(Theme.paper, in: .rect(cornerRadius: 20))
                    }
                    ConsentRow(isOn: $notifications, symbol: "bell.badge.fill", title: "Notifiche", detail: "Promemoria, esito delle proposte, Caffè del Mattino.")
                    Text("Telefonate: Salute! chiama solo chi ha dato il consenso a un familiare, si presenta sempre come assistente automatico e smette se la persona dice «non chiamatemi più».")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .padding(.top, 6)
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Server del quartiere")
                            .font(.headline)
                        TextField("Indirizzo del server", text: $serverAddress)
                            .font(.body.monospaced())
                            .keyboardType(.URL)
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled()
                            .padding(14)
                            .background(Theme.paper, in: .rect(cornerRadius: 16))
                    }
                    .padding(.top, 6)
                    Button("Rivedi la schermata dei consensi", systemImage: "arrow.counterclockwise", action: reviewConsents)
                        .font(.headline)
                        .frame(minHeight: 48)
                }
                .padding()
            }
            .navigationTitle("Privacy e consensi")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Fatto", action: close)
                }
            }
            .onChange(of: interests) { _, isOn in
                if !isOn { store.clearInterests() }
            }
            .onChange(of: notifications) { _, isOn in
                if isOn {
                    Task { notifications = await Notifier.requestPermission() }
                } else {
                    Notifier.revoke()
                }
            }
        }
    }

    private func reviewConsents() {
        dismiss()
        acceptedService = false
    }

    private func close() {
        dismiss()
    }
}
