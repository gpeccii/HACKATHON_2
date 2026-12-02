import SwiftUI

/// "Sta scrivendo…" con i tre puntini animati (fermi se Riduci movimento è attivo).
struct TypingIndicator: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        HStack(spacing: 6) {
            ForEach(0..<3, id: \.self) { index in
                Circle()
                    .fill(.secondary)
                    .frame(width: 10, height: 10)
                    .symbolEffect(.pulse, isActive: !reduceMotion)
                    .phaseAnimator([0.3, 1.0]) { content, phase in
                        content.opacity(reduceMotion ? 0.6 : phase)
                    } animation: { _ in .easeInOut(duration: 0.5).delay(Double(index) * 0.15) }
            }
        }
        .padding(.horizontal, 18)
        .padding(.vertical, 14)
        .background(.white, in: .capsule)
        .accessibilityLabel("L'assistente sta scrivendo")
    }
}
