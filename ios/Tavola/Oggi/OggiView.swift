import SwiftUI

/// Home: il tuo prossimo posto, il Caffè del Mattino sulla prevenzione, gli appuntamenti ASL in evidenza.
struct OggiView: View {
    @Environment(TavolaStore.self) private var store
    @State private var selectedEvent: TableEvent?
    /// Resta com'era quando si torna in Home: aperto finché non si è letto tutto, poi ridotto.
    @State private var isQuizExpanded = true
    @State private var quizFrame = CGRect.zero
    @State private var scrollPosition = ScrollPosition(edge: .top)
    /// Dove si era fermi quando il quiz si è ridotto: serve a non far saltare la pagina.
    @State private var offsetBeforeCollapse: CGFloat?

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: Theme.spacing) {
                    ScreenHeader()

                    if let next = store.nextBooking {
                        NextSeatCard(event: next.event, booking: next.booking) { selectedEvent = next.event }
                    }

                    VStack(alignment: .leading, spacing: Theme.spacing) {
                        QuestionCard(question: store.todayQuestion, isExpanded: $isQuizExpanded)
                        if store.hasAnsweredToday, isQuizExpanded {
                            AgeChallengeCard(question: store.todayQuestion)
                        }
                    }
                    .onGeometryChange(for: CGRect.self) { $0.frame(in: .named("home")) } action: { old, new in
                        quizFrame = new
                        keepPlace(removedHeight: old.height - new.height)
                    }

                    SectionTitle(title: "Prevenzione in evidenza", subtitle: "Organizzata dalla ASL, con la colazione dopo")
                    PosterCarousel(events: Array(store.upcomingEvents.filter(\.kind.isPrevention).prefix(5)), onSelect: select)

                }
                .padding(.horizontal)
                .padding(.bottom, 30)
                .coordinateSpace(.named("home"))
            }
            .scrollPosition($scrollPosition)
            .onScrollPhaseChange { _, phase, context in
                if phase == .idle { collapseQuizIfRead(context.geometry) }
            }
            .background(alignment: .top) { MeshBackdrop().frame(height: 360).ignoresSafeArea() }
            .background(Theme.cream)
            .toolbarVisibility(.hidden, for: .navigationBar)
            .sheet(item: $selectedEvent) { event in
                EventDetailView(eventID: event.id)
            }
        }
    }

    /// Il quiz si riduce quando è uscito dallo schermo o si è arrivati in fondo alla pagina.
    private func collapseQuizIfRead(_ geometry: ScrollGeometry) {
        guard store.hasAnsweredToday, isQuizExpanded else { return }
        let isPastQuiz = geometry.visibleRect.minY >= quizFrame.maxY
        let isAtEnd = geometry.visibleRect.maxY >= geometry.contentSize.height - 30
        guard isPastQuiz || isAtEnd else { return }
        offsetBeforeCollapse = geometry.contentOffset.y
        isQuizExpanded = false
    }

    private func keepPlace(removedHeight: CGFloat) {
        guard let offset = offsetBeforeCollapse, removedHeight > 0 else { return }
        offsetBeforeCollapse = nil
        scrollPosition.scrollTo(y: max(0, offset - removedHeight))
    }

    private func select(_ event: TableEvent) {
        store.track(event.kind, weight: 1)
        selectedEvent = event
    }
}
