import SwiftUI

/// Io: livello, i miei posti, le mie proposte, missioni, quartiere.
struct IoView: View {
    @Environment(TavolaStore.self) private var store
    @State private var selectedEvent: TableEvent?

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: Theme.spacing) {
                    ScreenHeader(title: "Io", subtitle: "I tuoi posti, le tue proposte e il tuo quartiere.")
                    LevelCard()

                    SectionTitle(title: "I miei posti")
                    if store.myBookings.isEmpty {
                        ContentUnavailableView("Nessun posto prenotato", systemImage: "chair", description: Text("Scegli un evento e prenota: qui trovi il biglietto. Senza smartphone? Si stampa, o lo prenota un familiare."))
                            .card()
                    } else {
                        VStack(spacing: 8) {
                            ForEach(store.myBookings) { booking in
                                if let event = store.event(booking.eventID) {
                                    MyBookingRow(event: event, booking: booking) { selectedEvent = event }
                                }
                            }
                        }
                    }

                    if !store.myProposals.isEmpty {
                        SectionTitle(title: "Le mie proposte")
                        ForEach(store.myProposals) { proposal in
                            ProposalCard(proposal: proposal)
                        }
                    }

                    StampCard()
                    PointsCard()
                    SectionTitle(title: "Il quartiere")
                    ForEach(store.goals) { goal in
                        GoalCard(goal: goal)
                    }
                }
                .padding(.horizontal)
                .padding(.bottom, 30)
            }
            .background(alignment: .top) { MeshBackdrop(tint: .yellow).frame(height: 300).ignoresSafeArea() }
            .background(Theme.cream)
            .toolbarVisibility(.hidden, for: .navigationBar)
            .sheet(item: $selectedEvent) { event in
                EventDetailView(eventID: event.id)
            }
        }
    }
}
