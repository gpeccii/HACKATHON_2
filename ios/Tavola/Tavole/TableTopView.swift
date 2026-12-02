import SwiftUI

/// Il piano del tavolo, marrone con bordo grigio, vuoto, visto dall'alto.
struct TableTopView: View {
    var body: some View {
        Circle()
            .fill(Color(red: 0.60, green: 0.61, blue: 0.63))
            .shadow(color: .black.opacity(0.28), radius: 20, y: 18)
            .overlay {
                Circle()
                    .fill(Color(red: 0.57, green: 0.43, blue: 0.28))
                    .padding(7)
            }
            .frame(width: 500, height: 500)
    }
}
