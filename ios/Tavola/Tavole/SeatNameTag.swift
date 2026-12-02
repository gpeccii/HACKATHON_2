import SwiftUI

/// Il nome sopra una persona al tavolo: rosso per chi usa l'app, bianco per chi viene con lei.
/// Misure della tela del tavolo, poi ridotta.
struct SeatNameTag: View {
    let name: String
    let isMe: Bool

    var body: some View {
        Text(name.count > 11 ? name.prefix(10) + "…" : name)
            .font(.system(size: 38, weight: .bold))
            .foregroundStyle(isMe ? .white : Theme.accent)
            .padding(.horizontal, 18)
            .frame(minWidth: 84, minHeight: 52)
            .fixedSize()
            .background(isMe ? Theme.accent : .white, in: .capsule)
            .overlay { Capsule().strokeBorder(isMe ? .white : Theme.accent, lineWidth: 4) }
    }
}
