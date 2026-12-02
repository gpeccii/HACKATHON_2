import SwiftUI

/// Prenotazione. Per la prevenzione è una richiesta di appuntamento alla ASL:
/// l'email è quella dell'account e, con il consenso, riceve la conferma con orario e ambulatorio.
struct BookingSheet: View {
    @Environment(TavolaStore.self) private var store
    @Environment(\.dismiss) private var dismiss
    let eventID: String
    let onBooked: () -> Void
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
                            Text(event.requirement == .doctorRequest ? "Coperto organizza solo la mattina: non suggerisce analisi e non mostra risultati." : "Portala con te il giorno dell'appuntamento.")
                        }
                    }

                    if isASL {
                        Section {
                            LabeledContent("Email") {
                                Text(Account.email)
                                    .foregroundStyle(Theme.ink)
                            }
                            .font(.title3)
                            .frame(minHeight: Theme.controlHeight)
                            Toggle(isOn: $emailConsent) {
                                Text("La ASL può usare questa email solo per mandarmi la conferma dell'appuntamento")
                                    .font(.headline)
                            }
                            .tint(Theme.ok)
                            .frame(minHeight: Theme.controlHeight)
                        } header: {
                            Text("Conferma dell'appuntamento")
                        } footer: {
                            Text("La ASL ti manda l'appuntamento via email, con orario e ambulatorio. Qualche giorno prima ti telefona per chiederti conferma.")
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
                        BigButtonLabel(title: isSending ? "Invio…" : "Prenota il mio posto", systemImage: "chair.fill")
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

    private func canConfirm(_ event: TableEvent) -> Bool {
        let needsDocument = event.requirement == .aslInvitation || event.requirement == .doctorRequest
        let friendOK = !bringsFriend || !friendName.trimmingCharacters(in: .whitespaces).isEmpty
        let emailOK = !event.kind.isPrevention || emailConsent
        return (!needsDocument || hasDocument) && friendOK && emailOK && event.freeSeats >= (bringsFriend ? 2 : 1)
    }

    private func confirm() {
        guard let event = store.event(eventID) else { return }
        let companions = bringsFriend ? [friendName.trimmingCharacters(in: .whitespaces)] : []
        isSending = true
        Task {
            let ok = await store.book(event, companions: companions, role: role,
                                      email: event.kind.isPrevention ? Account.email : nil,
                                      emailConsent: emailConsent)
            isSending = false
            if ok {
                onBooked()
                dismiss()
            }
        }
    }

    private func close() {
        dismiss()
    }
}
