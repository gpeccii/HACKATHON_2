import SwiftUI

/// Prenotazione. Per la prevenzione è una richiesta di appuntamento alla ASL:
/// serve l'email (con consenso) per ricevere la conferma con orario e ambulatorio.
struct BookingSheet: View {
    @Environment(TavolaStore.self) private var store
    @Environment(\.dismiss) private var dismiss
    let eventID: String
    @AppStorage("profile.email") private var email = ""
    @State private var hasDocument = false
    @State private var emailConsent = false
    @State private var bringsFriend = false
    @State private var friendName = ""
    @State private var role = BookingRole.guest
    @State private var isSending = false

    var body: some View {
        NavigationStack {
            Form {
                if let event = store.event(eventID) {
                    let isASL = event.kind.isPrevention

                    if event.requirement == .aslInvitation || event.requirement == .doctorRequest {
                        Section {
                            Toggle(isOn: $hasDocument) {
                                Text(event.requirement == .aslInvitation ? "Ho la lettera d'invito della ASL" : "Ho la richiesta del medico")
                                    .font(.title3)
                            }
                            .tint(Theme.ok)
                            .frame(minHeight: Theme.controlHeight)
                        } footer: {
                            Text(event.requirement == .doctorRequest ? "Salute! organizza solo la mattina: non suggerisce analisi e non mostra risultati." : "Portala con te il giorno dell'appuntamento.")
                        }
                    }

                    if isASL {
                        Section {
                            TextField("La tua email", text: $email)
                                .font(.title3)
                                .keyboardType(.emailAddress)
                                .textContentType(.emailAddress)
                                .textInputAutocapitalization(.never)
                                .autocorrectionDisabled()
                            Toggle(isOn: $emailConsent) {
                                Text("La ASL può usare questa email solo per mandarmi la conferma dell'appuntamento")
                                    .font(.headline)
                            }
                            .tint(Theme.ok)
                            .frame(minHeight: Theme.controlHeight)
                        } header: {
                            Text("Conferma via email")
                        } footer: {
                            Text("La ASL riceve la richiesta, sceglie l'orario e l'ambulatorio e ti manda l'email. Nell'app vedrai \"In attesa\" finché non conferma.")
                        }
                    }

                    if event.welcomesHosts {
                        Section("Come vuoi partecipare?") {
                            Picker("Ruolo", selection: $role) {
                                Text("Dono il sangue").tag(BookingRole.guest)
                                Text("Accolgo chi dona").tag(BookingRole.welcomer)
                            }
                            .pickerStyle(.inline)
                            .labelsHidden()
                        }
                    }

                    Section {
                        Toggle(isOn: $bringsFriend) {
                            Text(isASL ? "Viene qualcuno con me" : "Vengo con qualcuno").font(.title3)
                        }
                        .tint(Theme.ok)
                        .frame(minHeight: Theme.controlHeight)
                        if bringsFriend {
                            TextField("Nome di chi viene con te", text: $friendName)
                                .font(.title3)
                                .textInputAutocapitalization(.words)
                        }
                    } footer: {
                        Text("Scrivi solo il nome di battesimo, e solo se è d'accordo. I punti vanno a tutti quelli al tavolo.")
                    }

                    if let error = store.lastError {
                        Section {
                            Label(error, systemImage: "exclamationmark.triangle.fill")
                                .foregroundStyle(Theme.accent)
                        }
                    }
                }
            }
            .scrollContentBackground(.hidden)
            .background(Theme.cream)
            .navigationTitle(store.event(eventID)?.kind.isPrevention == true ? "Appuntamento ASL" : "Il tuo posto")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Annulla", action: close)
                }
            }
            .safeAreaInset(edge: .bottom) {
                if let event = store.event(eventID) {
                    Button(action: confirm) {
                        BigButtonLabel(title: isSending ? "Invio…" : (event.kind.isPrevention ? "Richiedi l'appuntamento" : "Conferma il posto"),
                                       systemImage: event.kind.isPrevention ? "envelope.fill" : "checkmark")
                    }
                    .buttonStyle(.borderedProminent)
                    .buttonBorderShape(.capsule)
                    .controlSize(.extraLarge)
                    .tint(Theme.accent)
                    .disabled(isSending || !canConfirm(event))
                    .padding()
                }
            }
        }
    }

    private var emailLooksValid: Bool {
        let parts = email.trimmingCharacters(in: .whitespaces).split(separator: "@")
        return parts.count == 2 && parts[1].contains(".")
    }

    private func canConfirm(_ event: TableEvent) -> Bool {
        let needsDocument = event.requirement == .aslInvitation || event.requirement == .doctorRequest
        let friendOK = !bringsFriend || !friendName.trimmingCharacters(in: .whitespaces).isEmpty
        let emailOK = !event.kind.isPrevention || (emailLooksValid && emailConsent)
        return (!needsDocument || hasDocument) && friendOK && emailOK && event.freeSeats >= (bringsFriend ? 2 : 1)
    }

    private func confirm() {
        guard let event = store.event(eventID) else { return }
        let companions = bringsFriend ? [friendName.trimmingCharacters(in: .whitespaces)] : []
        isSending = true
        Task {
            let ok = await store.book(event, companions: companions, role: role,
                                      email: event.kind.isPrevention ? email.trimmingCharacters(in: .whitespaces) : nil,
                                      emailConsent: emailConsent)
            isSending = false
            if ok { dismiss() }
        }
    }

    private func close() {
        dismiss()
    }
}
