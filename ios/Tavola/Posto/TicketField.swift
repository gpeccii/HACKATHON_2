import SwiftUI

struct TicketField: View {
    let label: LocalizedStringResource
    let value: Text

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(label)
                .font(.caption.bold())
                .textCase(.uppercase)
                .foregroundStyle(.secondary)
            value
                .font(.title3.bold())
        }
        .accessibilityElement(children: .combine)
    }
}
