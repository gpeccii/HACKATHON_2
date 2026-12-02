import SwiftUI

/// Tazzina vista dall'alto, con piattino e cucchiaino.
struct CupArt: View {
    var drink = ArtColor.coffee
    var foam = ArtColor.crema
    var hasHeart = false

    var body: some View {
        ZStack {
            Circle().fill(ArtColor.porcelain).frame(width: 130, height: 130)
                .shadow(color: .black.opacity(0.25), radius: 6, y: 5)
            Circle().strokeBorder(ArtColor.rim, lineWidth: 2).frame(width: 112, height: 112)
            Capsule().fill(ArtColor.porcelain).frame(width: 44, height: 18)
                .shadow(color: .black.opacity(0.18), radius: 2, y: 2)
                .offset(x: 46).rotationEffect(.degrees(-35))
            Circle().fill(ArtColor.porcelain).frame(width: 88, height: 88)
                .shadow(color: .black.opacity(0.22), radius: 4, y: 3)
            Circle().fill(drink).strokeBorder(foam, lineWidth: hasHeart ? 12 : 6).frame(width: 74, height: 74)
            if hasHeart {
                Circle().fill(foam).frame(width: 60, height: 60)
                Image(systemName: "heart.fill").font(.system(size: 34)).foregroundStyle(ArtColor.porcelain)
            }
            Capsule().fill(ArtColor.steel).frame(width: 7, height: 46)
                .overlay(alignment: .top) { Ellipse().fill(ArtColor.steel).frame(width: 16, height: 22).offset(y: -12) }
                .shadow(color: .black.opacity(0.25), radius: 1.5, y: 1.5)
                .offset(x: -56).rotationEffect(.degrees(-28))
        }
        .frame(width: 130, height: 130)
    }
}
