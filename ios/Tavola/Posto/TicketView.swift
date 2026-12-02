import SwiftUI

/// Il posto prenotato: banner e dati essenziali. Gli appuntamenti della ASL hanno anche la ricevuta con il QR.
struct TicketView: View {
    let event: TableEvent
    let booking: Booking

    var body: some View {
        VStack(spacing: 0) {
            VStack(alignment: .leading, spacing: 8) {
                Chip(text: status, systemImage: booking.isPendingASL ? "hourglass" : "checkmark.circle.fill", onPhoto: true)
                Text(event.title)
                    .font(.title2.bold())
                    .foregroundStyle(.white)
            }
            .padding(20)
            .frame(maxWidth: .infinity, minHeight: 150, alignment: .bottomLeading)
            .background { EventBackdrop(kind: event.kind, fadeStart: .top) }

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
                if !event.kind.isPrevention, let breakfast = event.breakfast {
                    TicketField(label: "Dopo", value: Text(breakfast))
                }
            }
            .padding(20)
            .frame(maxWidth: .infinity, alignment: .leading)

            // Solo gli appuntamenti della ASL hanno la ricevuta: per gli eventi liberi basta il banner.
            if event.kind.isPrevention {
                Perforation()

                if booking.isPendingASL {
                    VStack(spacing: 10) {
                        Image(systemName: "envelope.badge.fill")
                            .font(.system(size: 44))
                            .foregroundStyle(Theme.accent)
                            .accessibilityHidden(true)
                        Text("Richiesta inviata alla ASL")
                            .font(.title3.bold())
                        Text("Ti arriverà un'email con l'orario e l'ambulatorio. Qualche giorno prima la ASL ti telefona per chiederti conferma.")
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
        }
        .background(Theme.paper)
        .clipShape(.rect(cornerRadius: Theme.cornerRadius))
    }

    private var status: Text {
        if booking.isPendingASL {
            Text("In attesa della ASL")
        } else if booking.role == .welcomer {
            Text(booking.role.label)
        } else {
            Text(event.kind.isPrevention ? "Appuntamento confermato" : "Hai il posto")
        }
    }
}
