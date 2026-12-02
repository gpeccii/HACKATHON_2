import SwiftUI

/// Il prossimo posto prenotato, in grande e in alto.
struct NextSeatCard: View {
    let event: TableEvent
    let booking: Booking
    let onOpen: () -> Void

    var body: some View {
        Button(action: onOpen) {
            HStack(spacing: 16) {
                EventArtwork(kind: event.kind, isCompact: true)
                    .frame(width: 84, height: 84)
                    .clipShape(.rect(cornerRadius: 20))
                    .accessibilityHidden(true)
                VStack(alignment: .leading, spacing: 4) {
                    Text(booking.isPendingASL ? "In attesa della conferma ASL" : "Il tuo prossimo appuntamento")
                        .font(.subheadline.bold())
                        .foregroundStyle(Theme.accent)
                    Text(event.title)
                        .font(.headline)
                        .multilineTextAlignment(.leading)
                    Text(booking.slot ?? event.date, format: .dateTime.weekday(.wide).day().month(.abbreviated).hour().minute())
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    if event.kind.isPrevention {
                        Text(booking.code)
                            .font(.subheadline.monospaced().bold())
                    }
                }
                Spacer(minLength: 0)
                Image(systemName: "chevron.right")
                    .foregroundStyle(.tertiary)
                    .accessibilityHidden(true)
            }
            .padding(14)
            .background(.white, in: .rect(cornerRadius: Theme.cornerRadius))
            .shadow(color: .black.opacity(0.06), radius: 16, y: 6)
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .combine)
    }
}
