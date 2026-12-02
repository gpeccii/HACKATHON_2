import SwiftUI

/// Primo avvio: benvenuto e consensi separati, spiegati in parole semplici.
/// Solo il primo è necessario; tutto il resto è facoltativo e si cambia quando si vuole.
struct ConsentView: View {
    @Environment(TavolaStore.self) private var store
    @AppStorage(ConsentKey.service) private var acceptedService = false
    @AppStorage(ConsentKey.ai) private var ai = false
    @AppStorage(ConsentKey.interests) private var interests = false
    @AppStorage(ConsentKey.showName) private var showName = false
    @State private var wantsNotifications = false
    @State private var agreesToService = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 22) {
                VStack(alignment: .leading, spacing: 10) {
                    Image(systemName: "cup.and.saucer.fill")
                        .font(.system(size: 44))
                        .foregroundStyle(Theme.accent)
                        .accessibilityHidden(true)
                    Text("Benvenuto in Salute!")
                        .font(.largeTitle.bold())
                    Text("La prevenzione si fa a tavola. Prima di cominciare, scegli tu cosa ci autorizzi a fare. L'app funziona anche se dici di no a tutto quello che è facoltativo.")
                        .font(.title3)
                        .foregroundStyle(.secondary)
                }
                .padding(.top, 30)

                ConsentRow(isOn: $agreesToService, symbol: "checkmark.shield.fill", title: "Uso del servizio (necessario)", detail: "Usiamo i dati delle tue prenotazioni solo per tenerti il posto. Non vendiamo dati e non facciamo pubblicità.")
                ConsentRow(isOn: $ai, symbol: "sparkles", title: "Assistente con intelligenza artificiale", detail: "Per proporre eventi in chat. Quello che scrivi lo legge un'IA: non scrivere dati sulla salute.")
                ConsentRow(isOn: $interests, symbol: "heart.text.square.fill", title: "Suggerimenti \"Per te\"", detail: "Ricordiamo solo sul telefono che tipo di eventi di comunità ti piacciono. Mai la prevenzione.")
                ConsentRow(isOn: $showName, symbol: "person.text.rectangle.fill", title: "Il mio nome sulle proposte", detail: "Se lo attivi, sugli eventi che proponi compare il tuo nome di battesimo. Altrimenti \"Un vicino\".")
                ConsentRow(isOn: $wantsNotifications, symbol: "bell.badge.fill", title: "Notifiche", detail: "Promemoria del posto, esito delle tue proposte, il Caffè del Mattino. Te le chiede anche iOS.")

                Button(action: start) {
                    BigButtonLabel(title: "Comincia", systemImage: "arrow.right")
                }
                .buttonStyle(.borderedProminent)
                .buttonBorderShape(.capsule)
                .controlSize(.extraLarge)
                .tint(Theme.accent)
                .disabled(!agreesToService)

                Text("Puoi cambiare idea quando vuoi da \"Privacy e consensi\". Dati sintetici per la demo dell'hackathon.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            .padding()
        }
        .background { MeshBackdrop().ignoresSafeArea() }
        .interactiveDismissDisabled()
    }

    private func start() {
        if !interests { store.clearInterests() }
        Task {
            if wantsNotifications { _ = await Notifier.requestPermission() }
            acceptedService = true
        }
    }
}
