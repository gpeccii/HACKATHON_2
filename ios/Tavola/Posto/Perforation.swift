import SwiftUI

/// Linea tratteggiata con i due fori laterali del biglietto.
struct Perforation: View {
    var body: some View {
        HStack(spacing: 0) {
            Circle().fill(Theme.cream).frame(width: 24, height: 24).offset(x: -12)
            Line()
                .stroke(Color(.systemGray4), style: StrokeStyle(lineWidth: 1.5, dash: [5, 5]))
                .frame(height: 2)
            Circle().fill(Theme.cream).frame(width: 24, height: 24).offset(x: 12)
        }
        .accessibilityHidden(true)
    }
}
