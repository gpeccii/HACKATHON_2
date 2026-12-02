import SwiftUI

/// Stile moderno: bianco, foto protagoniste, un solo colore vivo, caratteri di sistema in grassetto.
enum Theme {
    /// Rosso pomodoro scurito quanto basta per un contrasto di almeno 4,5:1 sul bianco (WCAG AA).
    static let accent = Color(red: 0.78, green: 0.20, blue: 0.10)
    static let ink = Color.primary
    static let cream = Color(.systemBackground)
    static let paper = Color(.secondarySystemBackground)
    static let line = Color(.separator).opacity(0.4)
    static let ok = Color(red: 0.05, green: 0.45, blue: 0.24)
    static let controlHeight = 56.0
    static let cornerRadius = 30.0
    static let spacing = 22.0
}

extension Font {
    /// Titoli: San Francisco in grassetto, scalano con Dynamic Type.
    static func menu(_ style: Font.TextStyle) -> Font {
        .system(style, weight: .bold)
    }
}
