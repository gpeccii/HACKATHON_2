import SwiftUI

/// Etichetta per pulsanti a capsula grandi e a tutta larghezza.
struct BigButtonLabel: View {
    let title: LocalizedStringResource
    var systemImage: String?

    var body: some View {
        HStack(spacing: 10) {
            if let systemImage {
                Image(systemName: systemImage)
            }
            Text(title)
                .multilineTextAlignment(.center)
        }
        .font(.title3.bold())
        .frame(maxWidth: .infinity, minHeight: Theme.controlHeight - 16)
    }
}
