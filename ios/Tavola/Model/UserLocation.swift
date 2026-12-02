import CoreLocation
import Observation

/// Posizione di chi usa l'app: solo con il consenso, solo per la mappa, mai salvata né inviata al server.
@Observable
final class UserLocation {
    private(set) var current: CLLocation?
    var isDenied = false

    /// Chiede il permesso a iOS e segue la posizione finché la mappa è visibile.
    func follow() async {
        let session = CLServiceSession(authorization: .whenInUse)
        defer {
            session.invalidate()
            current = nil
        }
        do {
            for try await update in CLLocationUpdate.liveUpdates() {
                if update.authorizationDenied || update.authorizationDeniedGlobally {
                    isDenied = true
                    return
                }
                if let location = update.location { current = location }
            }
        } catch is CancellationError {
            // La mappa è stata chiusa: niente da segnalare.
        } catch {
            isDenied = true
        }
    }
}
