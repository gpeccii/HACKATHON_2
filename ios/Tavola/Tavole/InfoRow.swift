import SwiftUI

struct InfoRow: View {
    let symbol: String
    let title: LocalizedStringResource
    let value: Text

    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            IconBadge(symbol: symbol)
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.subheadline.bold())
                    .foregroundStyle(.secondary)
                value
                    .font(.title3)
                    .foregroundStyle(Theme.ink)
            }
        }
        .accessibilityElement(children: .combine)
    }
}
