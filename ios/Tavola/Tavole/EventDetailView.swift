import SwiftUI

/// Dettaglio di una tavola: foto, tavolo rotondo, informazioni, prenotazione o telefonata a un familiare.
struct EventDetailView: View {
    @Environment(TavolaStore.self) private var store
    @Environment(\.dismiss) private var dismiss
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    let eventID: String
    /// Il pulsante è piccolo all'apertura e si ingrandisce quando si scende.
    @State private var isScrolled = false
    @State private var isBooking = false
    @State private var isCalling = false
    @State private var justBooked = false
    @State private var isOfferingCalendar = false
    @State private var isAddingToCalendar = false

    var body: some View {
        NavigationStack {
            ScrollView {
                if let event = store.event(eventID) {
                    let booking = store.booking(for: event)
                    VStack(alignment: .leading, spacing: Theme.spacing) {
                        VStack(alignment: .leading, spacing: 6) {
                            Chip(text: Text(event.kind.label), systemImage: event.kind.symbol, onPhoto: true)
                            Text(event.title)
                                .font(.menu(.largeTitle))
                                .lineHeight(.multiple(factor: 1))
                                .foregroundStyle(.white)
                            MealPointsRow(event: event, showsPoints: booking == nil && !event.isFull)
                        }
                        .padding(20)
                        .frame(maxWidth: .infinity, minHeight: 260, alignment: .bottomLeading)
                        .background { EventBackdrop(kind: event.kind) }
                        .clipShape(.rect(cornerRadius: Theme.cornerRadius))

                        RoundTableView(event: event, booking: booking)
                        Text(event.isFull ? "Tavola completa" : "\(event.taken) a tavola · \(event.freeSeats == 1 ? "1 posto libero" : "\(event.freeSeats) posti liberi")")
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
                            Label { Text(requirement) } icon: { IconBadge(symbol: "envelope.open.fill") }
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
            .onScrollGeometryChange(for: Bool.self) { geometry in
                geometry.contentOffset.y + geometry.contentInsets.top > 80
            } action: { _, scrolled in
                isScrolled = scrolled
            }
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Chiudi", action: close)
                }
            }
            .safeAreaInset(edge: .bottom) {
                if let event = store.event(eventID), store.booking(for: event) == nil {
                    Button(action: startBooking) {
                        Label(event.isFull ? "Completo" : "Prenota il mio posto", systemImage: "chair.fill")
                            .font(isScrolled ? .title3.bold() : .headline)
                            .padding(.horizontal, 8)
                            .frame(maxWidth: isScrolled ? .infinity : nil, minHeight: isScrolled ? 46 : 32)
                    }
                    .buttonStyle(.glassProminent)
                    .buttonBorderShape(.capsule)
                    .tint(Theme.accent)
                    .disabled(event.isFull)
                    .padding(.horizontal)
                    .padding(.bottom, 8)
                    .animation(reduceMotion ? nil : .snappy, value: isScrolled)
                }
            }
            .sheet(isPresented: $isBooking, onDismiss: offerCalendar) {
                BookingSheet(eventID: eventID, onBooked: noteBooking)
            }
            .background {
                CalendarPrompt(isPresented: $isOfferingCalendar, onAdd: addToCalendar)
                    .accessibilityHidden(true)
            }
            .sheet(isPresented: $isAddingToCalendar) {
                if let event = store.event(eventID) {
                    CalendarEventEditor(event: event)
                        .ignoresSafeArea()
                }
            }
            .sheet(isPresented: $isCalling) {
                CallSheet(eventID: eventID)
            }
        }
    }

    private func startBooking() {
        isBooking = true
    }

    private func noteBooking() {
        justBooked = true
    }

    /// Solo per gli eventi liberi: per la prevenzione l'orario lo assegna la ASL.
    private func offerCalendar() {
        guard justBooked, let event = store.event(eventID) else { return }
        justBooked = false
        isOfferingCalendar = !event.kind.isPrevention
    }

    private func addToCalendar() {
        isAddingToCalendar = true
    }

    private func startCall() {
        isCalling = true
    }

    private func close() {
        dismiss()
    }
}
