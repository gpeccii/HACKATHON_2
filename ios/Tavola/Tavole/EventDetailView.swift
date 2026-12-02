import SwiftUI

/// Dettaglio di una tavola: foto, tavolo rotondo, informazioni, prenotazione o telefonata a un familiare.
struct EventDetailView: View {
    @Environment(TavolaStore.self) private var store
    @Environment(\.dismiss) private var dismiss
    let eventID: String
    @State private var isBooking = false
    @State private var isCalling = false

    var body: some View {
        NavigationStack {
            ScrollView {
                if let event = store.event(eventID) {
                    let booking = store.booking(for: event)
                    VStack(alignment: .leading, spacing: Theme.spacing) {
                        ZStack(alignment: .bottomLeading) {
                            Image(event.photo)
                                .resizable()
                                .scaledToFill()
                                .frame(height: 260)
                                .frame(maxWidth: .infinity)
                                .clipped()
                                .accessibilityHidden(true)
                            LinearGradient(colors: [.clear, .black.opacity(0.7)], startPoint: .center, endPoint: .bottom)
                            VStack(alignment: .leading, spacing: 6) {
                                Chip(text: Text(event.kind.label), systemImage: event.kind.symbol, tint: event.kind.color, filled: true)
                                Text(event.title)
                                    .font(.menu(.largeTitle))
                                    .foregroundStyle(.white)
                            }
                            .padding(20)
                        }
                        .clipShape(.rect(cornerRadius: Theme.cornerRadius))

                        RoundTableView(event: event, isBooked: booking != nil)
                        Text(event.isFull ? "Tavola completa" : "\(event.taken) a tavola · \(event.freeSeats) posti liberi")
                            .font(.title3.bold())
                            .frame(maxWidth: .infinity)
                            .contentTransition(.numericText())
                            .animation(.default, value: event.taken)

                        VStack(alignment: .leading, spacing: 18) {
                            InfoRow(symbol: "calendar", title: "Quando", value: Text(event.date, format: .dateTime.weekday(.wide).day().month(.wide).hour().minute()))
                            InfoRow(symbol: "mappin.and.ellipse", title: "Dove", value: Text(event.place))
                            InfoRow(symbol: "person.3.fill", title: "Organizza", value: Text(event.host))
                            if let breakfast = event.breakfast {
                                InfoRow(symbol: "cup.and.saucer.fill", title: "Dopo", value: Text(breakfast))
                            }
                        }
                        .card()

                        if let requirement = event.requirement.label {
                            Label { Text(requirement) } icon: { Image(systemName: "envelope.open.fill") }
                                .font(.body.bold())
                                .foregroundStyle(Theme.accent)
                                .card()
                        }

                        if let note = event.note {
                            Text(note)
                                .font(.body)
                                .foregroundStyle(Theme.ink.opacity(0.8))
                        }

                        if let booking {
                            TicketView(event: event, booking: booking)
                        } else {
                            CallRelativeCard(action: startCall)
                        }
                    }
                    .padding()
                }
            }
            .background(Theme.cream)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Chiudi", action: close)
                }
            }
            .safeAreaInset(edge: .bottom) {
                if let event = store.event(eventID), store.booking(for: event) == nil {
                    Button(action: startBooking) {
                        BigButtonLabel(title: event.isFull ? "Completo" : (event.kind.isPrevention ? "Richiedi l'appuntamento" : "Prenota il mio posto"), systemImage: event.kind.isPrevention ? "envelope.fill" : "chair.fill")
                    }
                    .buttonStyle(.borderedProminent)
                    .buttonBorderShape(.capsule)
                    .controlSize(.extraLarge)
                    .tint(Theme.accent)
                    .disabled(event.isFull)
                    .padding(.horizontal)
                    .padding(.bottom, 8)
                }
            }
            .sheet(isPresented: $isBooking) {
                BookingSheet(eventID: eventID)
            }
            .sheet(isPresented: $isCalling) {
                CallSheet(eventID: eventID)
            }
        }
    }

    private func startBooking() {
        isBooking = true
    }

    private func startCall() {
        isCalling = true
    }

    private func close() {
        dismiss()
    }
}
