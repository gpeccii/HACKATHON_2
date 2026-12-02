import SwiftUI

/// Locandina a tutta foto per il carosello: testo sopra la foto, etichette in vetro.
struct PosterCard: View {
    let event: TableEvent
    let isBooked: Bool
    var height = 400.0

    var body: some View {
        // La cornice comanda la misura; la foto riempie lo sfondo senza allargarla.
        Color.clear
            .frame(height: height)
            .overlay {
                Image(event.photo)
                    .resizable()
                    .scaledToFill()
                    .accessibilityHidden(true)
            }
            .overlay {
                LinearGradient(colors: [.black.opacity(0.25), .clear, .black.opacity(0.85)], startPoint: .top, endPoint: .bottom)
            }
            .overlay(alignment: .bottomLeading) {
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    Text(event.kind.label)
                        .font(.subheadline.bold())
                        .foregroundStyle(.white)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 8)
                        .glassEffect(.clear, in: .capsule)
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
                HStack(spacing: 10) {
                    FaceStack(names: event.guests)
                    Text(event.isFull ? "Completa" : event.freeSeats == 1 ? "1 posto libero" : "\(event.freeSeats) posti liberi")
                        .font(.subheadline.bold())
                        .foregroundStyle(.white)
                    Spacer()
                    if event.breakfast != nil {
                        Image(systemName: "cup.and.saucer.fill")
                            .font(.title3)
                            .foregroundStyle(.white)
                            .frame(width: 48, height: 48)
                            .background(.ultraThinMaterial, in: .circle)
                            .environment(\.colorScheme, .dark)
                            .accessibilityLabel("Colazione dopo")
                    }
                }
            }
            .padding(20)
            }
        .clipShape(.rect(cornerRadius: Theme.cornerRadius))
        .accessibilityElement(children: .combine)
    }
}
