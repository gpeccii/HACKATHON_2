import SwiftUI

/// Aspetto di una persona al tavolo. Figure decorative: non dicono chi è davvero seduto.
struct PersonLook {
    enum Hair { case short, long, bun, bald }

    let hair: Hair
    let hairColor: Color
    let skin: Color
    let shirt: Color

    /// Donne e uomini, giovani e anziani, mescolati sempre allo stesso modo.
    static func guest(_ index: Int) -> PersonLook {
        let hair = [Hair.bun, .short, .long, .bald, .long, .bald, .bun, .short][index % 8]
        let isElder = hair == .bun || hair == .bald
        return PersonLook(hair: hair,
                          hairColor: isElder ? grays[index % grays.count] : darks[index % darks.count],
                          skin: skins[index % skins.count],
                          shirt: shirts[index % shirts.count])
    }

    /// Chi usa l'app: maglia rossa e taglio neutro, perché il genere non lo conosciamo.
    static let me = PersonLook(hair: .short, hairColor: darks[1], skin: skins[0], shirt: Theme.accent)

    private static let shirts = [Color(red: 0.31, green: 0.49, blue: 0.67), Color(red: 0.79, green: 0.54, blue: 0.24),
                                 Color(red: 0.42, green: 0.56, blue: 0.44), Color(red: 0.54, green: 0.42, blue: 0.66),
                                 Color(red: 0.25, green: 0.54, blue: 0.55), Color(red: 0.71, green: 0.45, blue: 0.54)]
    private static let skins = [Color(red: 0.95, green: 0.78, blue: 0.65), Color(red: 0.88, green: 0.67, blue: 0.52),
                                Color(red: 0.79, green: 0.56, blue: 0.40), Color(red: 0.95, green: 0.78, blue: 0.65),
                                Color(red: 0.55, green: 0.35, blue: 0.24)]
    private static let darks = [Color(red: 0.23, green: 0.16, blue: 0.13), Color(red: 0.42, green: 0.26, blue: 0.15),
                                Color(red: 0.12, green: 0.10, blue: 0.09), Color(red: 0.64, green: 0.40, blue: 0.18)]
    private static let grays = [Color(red: 0.87, green: 0.85, blue: 0.84), Color(red: 0.77, green: 0.75, blue: 0.72)]
}
