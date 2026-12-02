import Foundation

enum EventsLayout: String, CaseIterable, Identifiable {
    case list, map

    var id: String { rawValue }
}
