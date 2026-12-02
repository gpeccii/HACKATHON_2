import SwiftUI

/// Una persona seduta vista dall'alto, rivolta verso il basso (verso il tavolo).
struct SeatedPersonView: View {
    let look: PersonLook

    var body: some View {
        ZStack {
            Capsule().fill(look.shirt).brightness(-0.06).frame(width: 24, height: 66)
                .rotationEffect(.degrees(-9)).position(x: 26, y: 113)
            Capsule().fill(look.shirt).brightness(-0.06).frame(width: 24, height: 66)
                .rotationEffect(.degrees(9)).position(x: 94, y: 113)
            Circle().fill(look.skin).frame(width: 20, height: 20).position(x: 32, y: 148)
            Circle().fill(look.skin).frame(width: 20, height: 20).position(x: 88, y: 148)
            Ellipse().fill(look.shirt).frame(width: 100, height: 58)
                .shadow(color: .black.opacity(0.22), radius: 5, y: 4).position(x: 60, y: 79)
            if look.hair == .long {
                Ellipse().fill(look.hairColor).frame(width: 66, height: 64).position(x: 60, y: 68)
            }
            if look.hair == .bun {
                Circle().fill(look.hairColor).strokeBorder(.black.opacity(0.15), lineWidth: 3)
                    .frame(width: 28, height: 28).position(x: 60, y: 48)
            }
            Ellipse().fill(look.skin).frame(width: 60, height: 15).position(x: 60, y: 83)
            Ellipse().fill(look.skin).frame(width: 10, height: 12).position(x: 60, y: 108)
            Ellipse().fill(look.skin).frame(width: 52, height: 55)
                .shadow(color: .black.opacity(0.22), radius: 3, y: 2).position(x: 60, y: 81)
            Ellipse().fill(look.hairColor).frame(width: 54, height: 47).position(x: 60, y: 75)
            if look.hair == .bald {
                Ellipse().fill(look.skin).frame(width: 38, height: 44).position(x: 60, y: 82)
            }
            if look.hair == .long {
                Capsule().fill(.white.opacity(0.38)).frame(width: 2, height: 40).position(x: 60, y: 76)
            }
        }
        .frame(width: 120, height: 160)
    }
}
