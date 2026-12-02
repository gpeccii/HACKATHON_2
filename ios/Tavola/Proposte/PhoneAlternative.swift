import SwiftUI

/// Chi preferisce parlare può proporre anche al telefono.
struct PhoneAlternative: View {
    private let number = "+12242325747"

    var body: some View {
        if let url = URL(string: "tel:\(number)") {
            Link(destination: url) {
                Label("Preferisci parlare? Chiama Salute! e racconta la tua idea", systemImage: "phone.fill")
                    .font(.headline)
                    .padding(.vertical, 8)
            }
            .tint(Theme.accent)
        }
    }
}
