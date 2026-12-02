import SwiftUI

/// Riga compatta dell'elenco: miniatura, titolo, quando, posti.
struct EventRow: View {
    let event: TableEvent
    let isBooked: Bool

    var body: some View {
        HStack(spacing: 14) {
            EventArtwork(kind: event.kind, isCompact: true)
                .frame(width: 92, height: 92)
                .clipShape(.rect(cornerRadius: 20))
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 4) {
                Label { Text(event.kind.label) } icon: { Image(systemName: event.kind.symbol).foregroundStyle(event.kind.color) }
                    .font(.subheadline.bold())
                    .foregroundStyle(.secondary)
                Text(event.title)
                    .font(.headline)
                    .multilineTextAlignment(.leading)
                Text(event.date, format: .dateTime.weekday(.abbreviated).day().month(.abbreviated).hour().minute())
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                if let meal = event.mealLabel {
                    Label { Text(meal) } icon: { Image(systemName: event.kind.mealSymbol) }
                        .font(.subheadline.bold())
                        .foregroundStyle(Theme.accent)
                }
                if isBooked {
                    Label("Hai il posto", systemImage: "checkmark.circle.fill")
                        .font(.subheadline.bold())
                        .foregroundStyle(Theme.ok)
                } else {
                    Text(event.isFull ? "Completa" : event.freeSeats == 1 ? "1 posto libero" : "\(event.freeSeats) posti liberi")
                        .font(.subheadline.bold())
                }
            }
            Spacer(minLength: 0)
            Image(systemName: "chevron.right")
                .foregroundStyle(.tertiary)
                .accessibilityHidden(true)
        }
        .padding(10)
        .background(Theme.paper, in: .rect(cornerRadius: 26))
        .accessibilityElement(children: .combine)
    }
}
