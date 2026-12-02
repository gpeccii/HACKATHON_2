import EventKitUI

/// Chiude la scheda di Calendario dopo il salvataggio o l'annullamento.
final class CalendarEventCoordinator: NSObject, EKEventEditViewDelegate {
    private let onFinish: () -> Void

    init(onFinish: @escaping () -> Void) {
        self.onFinish = onFinish
    }

    func eventEditViewController(_ controller: EKEventEditViewController, didCompleteWith action: EKEventEditViewAction) {
        onFinish()
    }
}
