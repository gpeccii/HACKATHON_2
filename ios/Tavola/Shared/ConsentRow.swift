import SwiftUI

/// Un consenso: interruttore grande con titolo e spiegazione.
struct ConsentRow: View {
    @Binding var isOn: Bool
    let symbol: String
    let title: LocalizedStringResource
    let detail: LocalizedStringResource

    var body: some View {
        Toggle(isOn: $isOn) {
            HStack(alignment: .top, spacing: 14) {
                Image(systemName: symbol)
                    .font(.title3)
                    .foregroundStyle(Theme.accent)
                    .frame(width: 30)
                    .accessibilityHidden(true)
                VStack(alignment: .leading, spacing: 4) {
                    Text(title).font(.headline)
                    Text(detail).font(.subheadline).foregroundStyle(.secondary)
                }
            }
        }
        .tint(Theme.ok)
        .padding(18)
        .background(.white.opacity(0.85), in: .rect(cornerRadius: 24))
    }
}
