import SwiftUI

/// Il biglietto in stile Wallet: foto in testa, dati essenziali, QR vero.
struct TicketView: View {
    let event: TableEvent
    let booking: Booking

    var body: some View {
        VStack(spacing: 0) {
            ZStack(alignment: .bottomLeading) {
                Image(event.photo)
                    .resizable()
                    .scaledToFill()
                    .frame(height: 150)
                    .frame(maxWidth: .infinity)
                    .clipped()
                    .accessibilityHidden(true)
                LinearGradient(colors: [.clear, .black.opacity(0.75)], startPoint: .top, endPoint: .bottom)
                HStack {
                    Text(event.title)
                        .font(.title2.bold())
                        .foregroundStyle(.white)
                    Spacer()
                    Chip(text: booking.isPendingASL ? Text("In attesa della ASL") : Text(booking.role.label), systemImage: booking.isPendingASL ? "hourglass" : nil, onPhoto: true)
                }
                .padding(18)
            }
            .frame(height: 150)

            VStack(alignment: .leading, spacing: 14) {
                HStack(alignment: .top) {
                    TicketField(label: "Quando", value: Text(booking.slot ?? event.date, format: .dateTime.weekday(.abbreviated).day().month(.abbreviated)))
                    Spacer()
                    TicketField(label: "Ore", value: booking.isPendingASL ? Text("da confermare") : Text(booking.slot ?? event.date, format: .dateTime.hour().minute()))
                    Spacer()
                    TicketField(label: "Posti", value: Text("\(1 + booking.companions.count)"))
                }
                TicketField(label: "Dove", value: Text(booking.room.map { "\(event.place) · \($0)" } ?? event.place))
                if !booking.companions.isEmpty {
                    TicketField(label: "Con", value: Text(booking.companions.formatted()))
                }
            }
            .padding(20)
            .frame(maxWidth: .infinity, alignment: .leading)

            Perforation()

            if booking.isPendingASL {
                VStack(spacing: 10) {
                    Image(systemName: "envelope.badge.clock.fill")
                        .font(.system(size: 44))
                        .foregroundStyle(Theme.accent)
                        .accessibilityHidden(true)
                    Text("Richiesta inviata alla ASL")
                        .font(.title3.bold())
                    Text("Ti arriverà un'email con l'orario e l'ambulatorio. Te lo segnaliamo anche qui.")
                        .font(.body)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                }
                .padding(22)
                .frame(maxWidth: .infinity)
            } else {
            VStack(spacing: 10) {
                QRCodeView(text: booking.code)
                    .frame(width: 150, height: 150)
                    .padding(10)
                    .background(.white, in: .rect(cornerRadius: 16))
                    .accessibilityLabel("Codice QR del posto")
                Text(booking.code)
                    .font(.title3.monospaced().bold())
                if let breakfast = event.breakfast {
                    Label(breakfast, systemImage: "cup.and.saucer.fill")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                }
            }
            .padding(20)
            .frame(maxWidth: .infinity)
            }
        }
        .background(Theme.paper)
        .clipShape(.rect(cornerRadius: Theme.cornerRadius))
    }
}
