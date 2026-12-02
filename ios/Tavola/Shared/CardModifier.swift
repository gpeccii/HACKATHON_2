import SwiftUI

/// Card grigio chiaro, angoli morbidi, nessun bordo.
struct CardModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding(20)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Theme.paper, in: .rect(cornerRadius: Theme.cornerRadius))
    }
}

extension View {
    func card() -> some View {
        modifier(CardModifier())
    }
}
