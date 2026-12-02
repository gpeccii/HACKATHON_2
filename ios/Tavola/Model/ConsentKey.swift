import Foundation

/// Chiavi dei consensi (salvati solo sul telefono). Solo il primo è necessario per usare l'app.
enum ConsentKey {
    static let service = "consent.service"
    static let ai = "consent.ai"
    static let calls = "consent.calls"
    static let showName = "consent.showName"
    static let interests = "consent.interests"
    static let notifications = "consent.notifications"
    static let location = "consent.location"
    static let firstName = "profile.firstName"

    static func isGranted(_ key: String) -> Bool {
        UserDefaults.standard.bool(forKey: key)
    }
}
