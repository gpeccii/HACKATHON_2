import SwiftUI

/// Il tavolo visto dall'alto: persone sedute, sedie libere, il tuo posto e quello di chi viene con te.
/// Nell'app i nomi degli accompagnatori compaiono solo a chi ha prenotato.
struct RoundTableView: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    let event: TableEvent
    let booking: Booking?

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
        let companions = booking?.companions ?? []
        // Chi ha prenotato e i suoi accompagnatori occupano gli ultimi posti, uno accanto all'altro.
        let mySeat = booking == nil ? nil : max(0, filled - 1 - companions.count)
        ZStack {
            ForEach(0..<places, id: \.self) { index in
                ChairView()
                    .offset(y: index < filled ? -322 : -300)
                    .rotationEffect(.degrees(Double(index) * step))
            }
            TableTopView()
            ForEach(0..<filled, id: \.self) { index in
                SeatedPersonView(look: index == mySeat ? .me : .guest(event.firstLook + index))
                    .offset(y: -315)
                    .rotationEffect(.degrees(Double(index) * step))
                    .transition(.opacity)
            }
            if let mySeat {
                SeatNameTag(name: String(localized: "Tu"), isMe: true)
                    .offset(tagOffset(seat: mySeat, step: step))
                ForEach(companions.indices, id: \.self) { index in
                    SeatNameTag(name: companions[index], isMe: false)
                        .offset(companionOffset(seat: mySeat + 1 + index, step: step, name: companions[index]))
                }
            }
        }
        .frame(width: Self.canvas, height: Self.canvas)
        .scaleEffect(Self.size / Self.canvas)
        .frame(width: Self.size, height: Self.height)
        .frame(maxWidth: .infinity)
        .animation(reduceMotion ? nil : .spring, value: event.taken)
        .accessibilityElement()
        .accessibilityLabel(Text(summary(companions: companions)))
    }

    private func tagOffset(seat: Int, step: Double) -> CGSize {
        let angle = Double(seat) * step * .pi / 180
        return CGSize(width: sin(angle) * 400, height: -cos(angle) * 400)
    }

    /// Il nome di un accompagnatore si sposta dal lato opposto al tuo, così non copre la persona,
    /// e resta dentro lo schermo anche se è lungo.
    private func companionOffset(seat: Int, step: Double, name: String) -> CGSize {
        let base = tagOffset(seat: seat, step: step)
        let halfWidth = Double(min(name.count, 11)) * 10.5 + 18
        let limit = 505 - halfWidth
        let angle = Double(seat) * step * .pi / 180
        return CGSize(width: min(limit, max(-limit, base.width)), height: base.height + sin(angle) * 84)
    }

    private func summary(companions: [String]) -> LocalizedStringResource {
        if booking == nil {
            "Tavolo: \(event.taken) posti occupati su \(event.seats)"
        } else if companions.isEmpty {
            "Tavolo: \(event.taken) posti occupati su \(event.seats), uno è il tuo"
        } else {
            "Tavolo: \(event.taken) posti occupati su \(event.seats), tu e \(companions.formatted()) siete vicini"
        }
    }
}
