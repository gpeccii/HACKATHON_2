import SwiftUI

/// Locandina grafica per il carosello: testo sullo sfondo dell'evento, etichette scure.
struct PosterCard: View {
    let event: TableEvent
    let isBooked: Bool
    var height = 400.0
    /// Con il testo grande la locandina si allunga, così il titolo resta sotto il disegno.
    @ScaledMetric private var textScale = 1.0

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Chip(text: Text(event.kind.label), onPhoto: true)
                Spacer()
                if isBooked {
                    Chip(text: Text("Hai il posto"), systemImage: "checkmark", tint: Theme.ok, filled: true)
                }
            }
            Spacer()
            Text(event.title)
                .font(.title.bold())
                .foregroundStyle(.white)
                .multilineTextAlignment(.leading)
                .fixedSize(horizontal: false, vertical: true)
            Text(event.date, format: .dateTime.weekday(.wide).day().month(.wide).hour().minute())
                .font(.title3)
                .foregroundStyle(.white.opacity(0.9))
            MealPointsRow(event: event, showsPoints: !isBooked && !event.isFull)
            HStack(spacing: 10) {
                FaceStack(count: event.taken, firstLook: event.firstLook)
                Text(event.isFull ? "Completa" : event.freeSeats == 1 ? "1 posto libero" : "\(event.freeSeats) posti liberi")
                    .font(.subheadline.bold())
                    .foregroundStyle(.white)
                Spacer(minLength: 0)
            }
        }
        .padding(20)
        .frame(maxWidth: .infinity, minHeight: height * min(textScale, 1.6), maxHeight: .infinity)
        .background { EventBackdrop(kind: event.kind) }
        .clipShape(.rect(cornerRadius: Theme.cornerRadius))
        .accessibilityElement(children: .combine)
    }
}
