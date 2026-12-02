import CoreLocation
import Foundation

/// Una tavola: un evento con posti a sedere. Per la prevenzione ogni posto è un appuntamento fissato.
struct TableEvent: Identifiable, Equatable {
    let id: String
    let kind: EventKind
    let title: String
    let date: Date
    let place: String
    let neighborhood: String
    let host: String
    let seats: Int
    var taken: Int
    let breakfast: String?
    let requirement: Requirement
    let note: String?
    /// Per la donazione: gli over 65 possono essere "chi accoglie".
    let welcomesHosts: Bool
    /// Foto della locandina (nel catalogo delle risorse).
    let photo: String
    let latitude: Double
    let longitude: Double

    /// Da quale aspetto partire: le persone di un evento sono le stesse in locandina e al tavolo.
    var firstLook: Int { id.unicodeScalars.reduce(0) { $0 + Int($1.value) } }
    var freeSeats: Int { max(0, seats - taken) }
    /// "Colazione insieme dopo", solo se l'evento la prevede davvero.
    var mealLabel: LocalizedStringResource? { breakfast == nil ? nil : kind.mealLabel }
    var isFull: Bool { freeSeats == 0 }
    var coordinate: CLLocationCoordinate2D { CLLocationCoordinate2D(latitude: latitude, longitude: longitude) }
}
