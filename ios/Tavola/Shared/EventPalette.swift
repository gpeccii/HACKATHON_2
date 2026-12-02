import SwiftUI

/// Colori dello sfondo di un evento: base scura (testo bianco leggibile), tono medio e accento chiaro.
struct EventPalette {
    let base: Color
    let mid: Color
    let accent: Color

    init(kind: EventKind) {
        let (base, mid, accent) = switch kind {
        case .screeningMammella: (0x7A1742, 0xB12765, 0xFFB7D2)
        case .screeningCervice: (0x43226E, 0x6B3FA6, 0xD6C2FF)
        case .screeningColon: (0x0A4450, 0x13707D, 0x9BE8E2)
        case .vaccino: (0x12356F, 0x1F5DB8, 0xB5D5FF)
        case .prelievo: (0x741620, 0xAF2B38, 0xFFC0B8)
        case .donazione: (0x8A1A12, 0xC7331A, 0xFFD0B8)
        case .cena: (0x26215A, 0x463C9C, 0xF6CF7E)
        case .pranzo: (0x7C3505, 0xB9580F, 0xFFD89A)
        case .camminata: (0x144A2A, 0x20733F, 0xC3EBA6)
        case .carte: (0x45280F, 0x77491F, 0xF3D3A4)
        case .cucina: (0x5C3D00, 0x8D6200, 0xFFE38C)
        }
        self.base = Self.color(base)
        self.mid = Self.color(mid)
        self.accent = Self.color(accent)
    }

    private static func color(_ hex: Int) -> Color {
        Color(red: Double(hex >> 16 & 0xFF) / 255, green: Double(hex >> 8 & 0xFF) / 255, blue: Double(hex & 0xFF) / 255)
    }
}
