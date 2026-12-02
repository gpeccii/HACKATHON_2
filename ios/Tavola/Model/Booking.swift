import Foundation

/// Il posto prenotato: un biglietto con codice, eventuali accompagnatori e ruolo.
struct Booking: Identifiable, Equatable {
    let id: String
    let eventID: String
    let code: String
    var companions: [String]
    var role: BookingRole
    var via: String = "app"
    /// "richiesta" (in attesa della ASL) o "confermato".
    var status: String = "confermato"
    /// Orario e ambulatorio assegnati dalla ASL.
    var slot: Date?
    var room: String?

    var isPendingASL: Bool { status == "richiesta" }
}
