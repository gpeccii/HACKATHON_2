import SwiftUI

/// Una voce della proposta: spunta verde quando è compilata, cerchio vuoto altrimenti.
struct DraftField: View {
    let label: LocalizedStringResource
    let value: String

    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: 12) {
            Image(systemName: value.isEmpty ? "circle.dashed" : "checkmark.circle.fill")
                .foregroundStyle(value.isEmpty ? Color.secondary : Theme.ok)
                .font(.title3)
                .contentTransition(.symbolEffect(.replace))
                .accessibilityHidden(true)
            Text(label)
                .font(.headline)
                .frame(minWidth: 70, alignment: .leading)
            Text(value.isEmpty ? "da definire" : value)
                .font(.body)
                .foregroundStyle(value.isEmpty ? .secondary : .primary)
        }
        .accessibilityElement(children: .combine)
    }
}
