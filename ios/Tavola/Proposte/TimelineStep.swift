import SwiftUI

struct TimelineStep: View {
    let title: LocalizedStringResource
    let done: Bool
    let isLast: Bool
    var failed = false

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: 0) {
                Image(systemName: failed ? "xmark.circle.fill" : (done ? "checkmark.circle.fill" : "circle"))
                    .font(.title3)
                    .foregroundStyle(failed ? Theme.accent : (done ? Theme.ok : Color.secondary))
                if !isLast {
                    Rectangle()
                        .fill(done ? Theme.ok : Color(.systemGray4))
                        .frame(height: 3)
                }
            }
            Text(title)
                .font(.caption.bold())
                .foregroundStyle(done ? .primary : .secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
