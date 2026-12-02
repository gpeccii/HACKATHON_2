import SwiftUI

/// Idee pronte da toccare, per chi non sa da dove cominciare.
struct IdeaChips: View {
    let ideas: [LocalizedStringResource]
    let onPick: (String) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            ForEach(ideas.indices, id: \.self) { index in
                Button {
                    onPick(String(localized: ideas[index]))
                } label: {
                    Text(ideas[index])
                        .font(.headline)
                        .multilineTextAlignment(.leading)
                        .padding(.horizontal, 18)
                        .padding(.vertical, 8)
                        .frame(minHeight: 48)
                }
                .buttonStyle(.plain)
                .foregroundStyle(Theme.accent)
                .glassCapsule()
            }
        }
    }
}
