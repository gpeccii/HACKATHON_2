import EventKit
import EventKitUI
import SwiftUI

/// La scheda di Calendario già compilata. Salva solo se la persona conferma e non serve il permesso.
struct CalendarEventEditor: UIViewControllerRepresentable {
    @Environment(\.dismiss) private var dismiss
    let event: TableEvent

    func makeUIViewController(context: Context) -> EKEventEditViewController {
        let store = EKEventStore()
        let entry = EKEvent(eventStore: store)
        entry.title = event.title
        entry.startDate = event.date
        // La durata non è indicata: due ore, modificabili nella scheda.
        entry.endDate = event.date.addingTimeInterval(2 * 60 * 60)
        entry.location = event.place
        entry.addAlarm(EKAlarm(relativeOffset: -2 * 60 * 60))
        let controller = EKEventEditViewController()
        controller.eventStore = store
        controller.event = entry
        controller.editViewDelegate = context.coordinator
        return controller
    }

    func updateUIViewController(_ controller: EKEventEditViewController, context: Context) { }

    func makeCoordinator() -> CalendarEventCoordinator {
        CalendarEventCoordinator { dismiss() }
    }
}
