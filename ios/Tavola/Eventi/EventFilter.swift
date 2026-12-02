import Foundation

enum EventFilter: String, CaseIterable, Identifiable {
    case all, prevention, community

    var id: String { rawValue }

    var label: LocalizedStringResource {
        switch self {
        case .all: "Tutti"
        case .prevention: "Prevenzione"
        case .community: "Comunità"
        }
    }

    func includes(_ event: TableEvent) -> Bool {
        switch self {
        case .all: true
        case .prevention: event.kind.isPrevention
        case .community: !event.kind.isPrevention
        }
    }
}
