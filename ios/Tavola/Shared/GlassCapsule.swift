import SwiftUI

extension View {
    /// Vetro "Liquid Glass" di iOS a capsula, interattivo.
    func glassCapsule() -> some View {
        glassEffect(.regular.interactive(), in: .capsule)
    }
}
