import SwiftUI

/// Tre carte a ventaglio.
struct CardsArt: View {
    private let suits = ["suit.spade.fill", "suit.heart.fill", "suit.club.fill"]

    var body: some View {
        ZStack {
            ForEach(suits.indices, id: \.self) { index in
                RoundedRectangle(cornerRadius: 12)
                    .fill(ArtColor.porcelain)
                    .strokeBorder(ArtColor.rim, lineWidth: 1.5)
                    .overlay(alignment: .topLeading) {
                        Image(systemName: suits[index])
                            .font(.system(size: 22))
                            .foregroundStyle(index == 1 ? ArtColor.tomato : Color(red: 0.16, green: 0.16, blue: 0.18))
                            .padding(8)
                    }
                    .overlay {
                        if index == suits.count - 1 {
                            Image(systemName: suits[index])
                                .font(.system(size: 34))
                                .foregroundStyle(Color(red: 0.16, green: 0.16, blue: 0.18))
                                .offset(y: 10)
                        }
                    }
                    .frame(width: 76, height: 108)
                    .shadow(color: .black.opacity(0.25), radius: 4, y: 3)
                    .rotationEffect(.degrees(Double(index - 1) * 26), anchor: .bottom)
                    .offset(y: 8)
            }
        }
        .frame(width: 180, height: 140)
    }
}
