import SwiftUI

struct FilterCapsule: View {
    let title: LocalizedStringResource
    let symbol: String
    let isOn: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Label { Text(title) } icon: { Image(systemName: symbol) }
                .font(.headline)
                .padding(.horizontal, 14)
                .frame(minHeight: 48)
                .foregroundStyle(isOn ? Theme.cream : Theme.ink)
                .background(isOn ? Theme.ink : Theme.paper, in: .capsule)
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isOn ? .isSelected : [])
    }
}
