import SwiftUI

/// Tipi di tavola: prevenzione (con appuntamento ASL) o comunità.
enum EventKind: String, CaseIterable, Identifiable {
    case screeningMammella, screeningCervice, screeningColon, vaccino, prelievo, donazione
    case cena, pranzo, camminata, carte, cucina

    var id: String { rawValue }

    var isPrevention: Bool {
        switch self {
        case .screeningMammella, .screeningCervice, .screeningColon, .vaccino, .prelievo, .donazione: true
        default: false
        }
    }

    var label: LocalizedStringResource {
        switch self {
        case .screeningMammella: "Screening mammella"
        case .screeningCervice: "Screening cervice"
        case .screeningColon: "Screening colon-retto"
        case .vaccino: "Giornata vaccinale"
        case .prelievo: "Prelievo del sangue"
        case .donazione: "Donazione del sangue"
        case .cena: "Cena"
        case .pranzo: "Pranzo"
        case .camminata: "Camminata"
        case .carte: "Carte"
        case .cucina: "Laboratorio di cucina"
        }
    }

    /// Cosa si fa insieme dopo l'esame, in due parole. Solo per la prevenzione.
    var mealLabel: LocalizedStringResource? {
        switch self {
        case .screeningColon: "Caffè insieme dopo"
        case .screeningMammella, .prelievo: "Colazione insieme dopo"
        case .screeningCervice: "Pranzo insieme dopo"
        case .vaccino: "Merenda insieme dopo"
        case .donazione: "Ristoro insieme dopo"
        case .cena, .pranzo, .camminata, .carte, .cucina: nil
        }
    }

    var mealSymbol: String {
        self == .screeningCervice ? "fork.knife" : "cup.and.saucer.fill"
    }

    var symbol: String {
        switch self {
        case .screeningMammella, .screeningCervice: "cross.case.fill"
        case .screeningColon: "stethoscope"
        case .vaccino: "syringe.fill"
        case .prelievo: "drop.fill"
        case .donazione: "heart.fill"
        case .cena: "moon.stars.fill"
        case .pranzo: "fork.knife"
        case .camminata: "figure.walk"
        case .carte: "suit.club.fill"
        case .cucina: "frying.pan.fill"
        }
    }

    var color: Color {
        switch self {
        case .screeningMammella: .pink
        case .screeningCervice: .purple
        case .screeningColon: .teal
        case .vaccino: .blue
        case .prelievo, .donazione: .red
        case .cena: .indigo
        case .pranzo: .orange
        case .camminata: .green
        case .carte: .brown
        case .cucina: .orange
        }
    }
}
