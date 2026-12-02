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

    var freeSeats: Int { max(0, seats - taken) }
    var isFull: Bool { freeSeats == 0 }
    var coordinate: CLLocationCoordinate2D { CLLocationCoordinate2D(latitude: latitude, longitude: longitude) }

    /// Nomi sintetici di chi è già seduto (solo per la demo, iniziali sulle facce).
    var guests: [String] {
        let pool = ["Lucia", "Franco", "Rita", "Marco", "Giulia", "Pino", "Elena", "Sara", "Tommaso", "Anna", "Bruno", "Carla"]
        let offset = id.unicodeScalars.reduce(0) { $0 + Int($1.value) } % pool.count
        return (0..<min(taken, 5)).map { pool[($0 + offset) % pool.count] }
    }
}
