import Foundation

enum BookingRole: String, Equatable {
    case guest
    case welcomer

    var label: LocalizedStringResource {
        switch self {
        case .guest: "Ospite"
        case .welcomer: "Chi accoglie"
        }
    }
}
