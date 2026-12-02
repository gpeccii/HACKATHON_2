import SwiftUI

/// Un evento a cui ci si è segnati, su una riga: titolo e stato. Si tocca per aprire la scheda.
struct MyBookingRow: View {
    let event: TableEvent
    let booking: Booking
    let onOpen: () -> Void

    var body: some View {
        Button(action: onOpen) {
            HStack(spacing: 12) {
                ViewThatFits(in: .horizontal) {
                    HStack(spacing: 8) {
                        title
                            .fixedSize()
                        Spacer(minLength: 8)
                        status
                            .fixedSize()
                    }
                    // Con il testo grande lo stato va sotto il titolo.
                    VStack(alignment: .leading, spacing: 2) {
                        title
                        status
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                Image(systemName: "chevron.right")
                    .font(.footnote.bold())
                    .foregroundStyle(.tertiary)
                    .accessibilityHidden(true)
            }
            .padding(.horizontal, 18)
            .padding(.vertical, 12)
            .frame(minHeight: Theme.controlHeight)
            .background(Theme.paper, in: .rect(cornerRadius: Theme.controlHeight / 2))
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
    }

    private var title: some View {
        Text(event.title)
            .font(.headline)
            .multilineTextAlignment(.leading)
    }

    private var status: some View {
        Label(booking.isPendingASL ? "In attesa" : "Confermato", systemImage: booking.isPendingASL ? "hourglass" : "checkmark.circle.fill")
            .font(.subheadline.bold())
            .foregroundStyle(booking.isPendingASL ? Theme.accent : Theme.ok)
            .labelIconToTitleSpacing(4)
    }
}
