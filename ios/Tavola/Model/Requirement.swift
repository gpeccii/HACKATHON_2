import Foundation

/// Cosa serve per sedersi a una tavola della prevenzione.
enum Requirement: Equatable {
    case none
    case aslInvitation
    case doctorRequest
    case adultDonor

    init(serverValue: String) {
        switch serverValue {
        case "aslInvitation": self = .aslInvitation
        case "doctorRequest": self = .doctorRequest
        case "adultDonor": self = .adultDonor
        default: self = .none
        }
    }

    var label: LocalizedStringResource? {
        switch self {
        case .none: nil
        case .aslInvitation: "Serve la lettera d'invito della ASL"
        case .doctorRequest: "Serve la richiesta del medico di famiglia"
        case .adultDonor: "Per donare: maggiorenni in buona salute, idoneità valutata sul posto"
        }
    }
}
