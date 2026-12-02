import SwiftUI

/// Tutti gli eventi, in elenco o sulla mappa, con un filtro semplice.
struct EventiView: View {
    @Environment(TavolaStore.self) private var store
    @State private var filter = EventFilter.all
    @State private var layout = EventsLayout.list
    @State private var selectedEvent: TableEvent?
    @State private var isProposing = false

    var body: some View {
        let events = store.upcomingEvents.filter(filter.includes)
        NavigationStack {
            VStack(alignment: .leading, spacing: 14) {
                VStack(alignment: .leading, spacing: 14) {
                    ScreenHeader(title: "Eventi", subtitle: "Prevenzione della ASL e tavole del quartiere.")
                    ScrollView(.horizontal) {
                        HStack(spacing: 8) {
                            ForEach(EventFilter.allCases) { option in
                                FilterCapsule(title: option.label, symbol: option.symbol, isOn: filter == option) { filter = option }
                            }
                        }
                    }
                    .scrollIndicators(.hidden)
                    .scrollClipDisabled()
                    Picker("Visualizza", selection: $layout) {
                        Label("Elenco", systemImage: "list.bullet").tag(EventsLayout.list)
                        Label("Mappa", systemImage: "map").tag(EventsLayout.map)
                    }
                    .pickerStyle(.segmented)
                    .controlSize(.extraLarge)
                }
                .padding(.horizontal)

                switch layout {
                case .list:
                    EventsList(events: events, onSelect: select)
                case .map:
                    EventsMapView(events: events, onSelect: select)
                        .clipShape(.rect(cornerRadius: Theme.cornerRadius))
                        .padding(.horizontal)
                        .padding(.bottom, 90)
                }
            }
            .background(alignment: .top) { MeshBackdrop(tint: .orange).frame(height: 300).ignoresSafeArea() }
            .background(Theme.cream)
            .toolbarVisibility(.hidden, for: .navigationBar)
            .overlay(alignment: .bottom) {
                Button(action: propose) {
                    Label("Proponi un evento", systemImage: "plus.bubble.fill")
                        .font(.title3.bold())
                        .padding(.horizontal, 26)
                        .frame(minHeight: Theme.controlHeight)
                }
                .buttonStyle(.plain)
                .foregroundStyle(Theme.accent)
                .glassCapsule()
                .padding(.bottom, 16)
            }
            .sheet(item: $selectedEvent) { event in
                EventDetailView(eventID: event.id)
            }
            .sheet(isPresented: $isProposing) {
                ProposeChatView()
            }
        }
    }

    private func select(_ event: TableEvent) {
        store.track(event.kind, weight: 1)
        selectedEvent = event
    }

    private func propose() {
        isProposing = true
    }
}
