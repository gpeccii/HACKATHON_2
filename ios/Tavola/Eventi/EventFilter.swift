import Foundation

/// Cosa mostrare: tutto, la prevenzione o un tipo di evento di comunità.
enum EventFilter: String, CaseIterable, Identifiable {
    case all, prevention, food, leisure, movement

    var id: String { rawValue }

    var label: LocalizedStringResource {
        switch self {
        case .all: "Tutti"
        case .prevention: "Prevenzione"
        case .food: "Cibo"
        case .leisure: "Svago"
        case .movement: "Movimento"
        }
    }

    var symbol: String {
        switch self {
        case .all: "square.grid.2x2.fill"
        case .prevention: "cross.case.fill"
        case .food: "fork.knife"
        case .leisure: "suit.club.fill"
        case .movement: "figure.walk"
        }
    }

    func includes(_ event: TableEvent) -> Bool {
        self == .all || self == EventFilter(kind: event.kind)
    }

    private init(kind: EventKind) {
        self = switch kind {
        case .screeningMammella, .screeningCervice, .screeningColon, .vaccino, .prelievo, .donazione: .prevention
        case .cena, .pranzo, .cucina: .food
        case .carte: .leisure
        case .camminata: .movement
        }
    }
}
