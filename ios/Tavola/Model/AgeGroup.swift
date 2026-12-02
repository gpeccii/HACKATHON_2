import Foundation

enum AgeGroup: String, CaseIterable, Identifiable {
    case under30, from30to64, over65

    var id: String { rawValue }

    var label: LocalizedStringResource {
        switch self {
        case .under30: "Under 30"
        case .from30to64: "30–64"
        case .over65: "Over 65"
        }
    }
}
