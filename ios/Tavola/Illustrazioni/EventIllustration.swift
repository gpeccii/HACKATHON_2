import SwiftUI

/// Cosa c'è in tavola, visto dall'alto: un'illustrazione per ogni tipo di evento.
struct EventIllustration: View {
    let kind: EventKind
    let size: Double
    /// Le illustrazioni sono disegnate su una tela di 200 punti, poi ridotte.
    private static let canvas = 200.0

    var body: some View {
        ZStack {
            switch kind {
            case .screeningColon:
                CupArt().scaleEffect(1.25)
            case .screeningMammella:
                CupArt(hasHeart: true).offset(x: -18, y: -22)
                CroissantArt().rotationEffect(.degrees(-12)).offset(x: 34, y: 54)
            case .screeningCervice:
                PlateArt { SaladArt() }
            case .vaccino:
                CupArt(drink: ArtColor.crust, foam: ArtColor.gold).offset(x: -18, y: -18)
                BiscuitArt().offset(x: 58, y: 34)
                BiscuitArt().offset(x: 22, y: 68)
            case .prelievo:
                GlassArt(drink: ArtColor.orange).scaleEffect(1.3).offset(x: -32, y: -32)
                CroissantArt().scaleEffect(1.1).offset(x: 24, y: 44)
            case .donazione:
                PlateArt(hasCutlery: false) {
                    Image(systemName: "heart.fill").font(.system(size: 70)).foregroundStyle(ArtColor.tomato)
                }
            case .cena:
                PlateArt { SaladArt().scaleEffect(0.85) }.offset(y: 18)
                GlassArt(drink: ArtColor.wine).scaleEffect(0.8).offset(x: 62, y: -66)
            case .pranzo:
                PlateArt { PastaArt() }
            case .camminata:
                WalkArt()
            case .carte:
                CardsArt()
            case .cucina:
                PanArt().offset(x: -16, y: 12)
            }
        }
        .frame(width: Self.canvas, height: Self.canvas)
        .scaleEffect(size / Self.canvas)
        .frame(width: size, height: size)
        .accessibilityHidden(true)
    }
}
