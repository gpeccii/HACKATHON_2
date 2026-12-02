import SwiftUI

/// Il tavolo visto dall'alto: anello di posti, pieni e liberi, con il tuo in evidenza.
struct RoundTableView: View {
    let event: TableEvent
    let isBooked: Bool
    private let chairs = 16

    var body: some View {
        let filled = Int((Double(event.taken) / Double(max(event.seats, 1)) * Double(chairs)).rounded())
        ZStack {
            Circle()
                .fill(Theme.paper)
                .padding(52)
            VStack(spacing: 2) {
                Text("\(event.taken)")
                    .font(.system(size: 54, weight: .bold, design: .rounded))
                    .contentTransition(.numericText())
                Text("a tavola")
                    .font(.headline)
                    .foregroundStyle(.secondary)
            }
            ForEach(0..<chairs, id: \.self) { index in
                let isMine = isBooked && index == filled - 1
                Circle()
                    .fill(isMine ? Theme.accent : (index < filled ? event.kind.color : Color(.systemGray5)))
                    .frame(width: 26, height: 26)
                    .overlay { Circle().strokeBorder(.white, lineWidth: 3) }
                    .offset(y: -122)
                    .rotationEffect(.degrees(Double(index) / Double(chairs) * 360))
            }
        }
        .frame(width: 280, height: 280)
        .frame(maxWidth: .infinity)
        .animation(.spring, value: event.taken)
        .accessibilityElement()
        .accessibilityLabel(Text("Tavolo: \(event.taken) posti occupati su \(event.seats)"))
    }
}
