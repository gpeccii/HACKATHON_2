import SwiftUI

/// Il tavolo visto dall'alto: persone sedute, sedie libere e il tuo posto in evidenza.
struct RoundTableView: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    let event: TableEvent
    let isBooked: Bool

    /// Il disegno è su una tela di 900 punti, poi ridotto.
    private static let canvas = 900.0
    private static let size = 320.0
    /// Altezza stretta sul disegno: i margini vuoti della tela non spingono giù il testo.
    private static let height = 280.0

    var body: some View {
        // Al massimo 12 posti per evento: ogni persona disegnata è un partecipante.
        let places = max(1, event.seats)
        let filled = min(places, event.taken)
        let step = 360 / Double(places)
        ZStack {
            ForEach(0..<places, id: \.self) { index in
                ChairView()
                    .offset(y: index < filled ? -322 : -300)
                    .rotationEffect(.degrees(Double(index) * step))
            }
            TableTopView()
            ForEach(0..<filled, id: \.self) { index in
                let isMine = isBooked && index == filled - 1
                SeatedPersonView(look: isMine ? .me : .guest(event.firstLook + index))
                    .offset(y: -315)
                    .rotationEffect(.degrees(Double(index) * step))
                    .transition(.opacity)
            }
            if isBooked {
                let angle = Double(filled - 1) * step * .pi / 180
                Text("Tu")
                    .font(.system(size: 38, weight: .bold))
                    .foregroundStyle(.white)
                    .frame(width: 84, height: 52)
                    .background(Theme.accent, in: .capsule)
                    .overlay { Capsule().strokeBorder(.white, lineWidth: 4) }
                    .offset(x: sin(angle) * 400, y: -cos(angle) * 400)
            }
        }
        .frame(width: Self.canvas, height: Self.canvas)
        .scaleEffect(Self.size / Self.canvas)
        .frame(width: Self.size, height: Self.height)
        .frame(maxWidth: .infinity)
        .animation(reduceMotion ? nil : .spring, value: event.taken)
        .accessibilityElement()
        .accessibilityLabel(Text(isBooked
            ? "Tavolo: \(event.taken) posti occupati su \(event.seats), uno è il tuo"
            : "Tavolo: \(event.taken) posti occupati su \(event.seats)"))
    }
}
