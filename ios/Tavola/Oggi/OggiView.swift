import SwiftUI

/// Oggi: il tuo prossimo posto, il Caffè del Mattino sulla prevenzione, gli appuntamenti ASL in evidenza.
struct OggiView: View {
    @Environment(TavolaStore.self) private var store
    @State private var selectedEvent: TableEvent?

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: Theme.spacing) {
                    ScreenHeader(title: "Buongiorno!", subtitle: "La prevenzione si fa a tavola, a \(store.homeNeighborhood).")

                    if let next = store.nextBooking {
                        NextSeatCard(event: next.event, booking: next.booking) { selectedEvent = next.event }
                    }

                    QuestionCard(question: store.todayQuestion)
                    if store.hasAnsweredToday {
                        AgeChallengeCard(question: store.todayQuestion)
                    }

                    SectionTitle(title: "Prevenzione in evidenza", subtitle: "Organizzata dalla ASL, con la colazione dopo")
                    PosterCarousel(events: Array(store.upcomingEvents.filter(\.kind.isPrevention).prefix(5)), onSelect: select)

                }
                .padding(.horizontal)
                .padding(.bottom, 30)
            }
            .background(alignment: .top) { MeshBackdrop().frame(height: 360).ignoresSafeArea() }
            .background(Theme.cream)
            .toolbarVisibility(.hidden, for: .navigationBar)
            .sheet(item: $selectedEvent) { event in
                EventDetailView(eventID: event.id)
            }
        }
    }

    private func select(_ event: TableEvent) {
        store.track(event.kind, weight: 1)
        selectedEvent = event
    }
}
