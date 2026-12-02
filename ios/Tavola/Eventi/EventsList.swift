import SwiftUI

/// Elenco: "Per te" (se acconsentito) e poi tutti gli eventi in ordine di data.
struct EventsList: View {
    @Environment(TavolaStore.self) private var store
    let events: [TableEvent]
    let onSelect: (TableEvent) -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                if !store.forYou.isEmpty {
                    SectionTitle(title: "Per te", subtitle: "In base alle tavole che ti piacciono")
                    PosterCarousel(events: Array(store.forYou.prefix(4)), onSelect: onSelect, height: 300)
                    SectionTitle(title: "Tutti")
                }
                if events.isEmpty {
                    ContentUnavailableView("Nessun evento", systemImage: "calendar", description: Text("Prova un altro filtro, o proponine uno tu."))
                }
                ForEach(events) { event in
                    Button { onSelect(event) } label: {
                        EventRow(event: event, isBooked: store.booking(for: event) != nil)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal)
            .padding(.bottom, 110)
        }
    }
}
