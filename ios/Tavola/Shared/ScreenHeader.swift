import SwiftUI

/// Testata comune: data e pulsante privacy, con titolo e sottotitolo facoltativi.
struct ScreenHeader: View {
    var title: LocalizedStringResource?
    var subtitle: LocalizedStringResource?
    @State private var isShowingPrivacy = false

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(Date.now, format: .dateTime.weekday(.wide).day().month(.wide))
                    .font(title == nil ? .title.bold() : .subheadline.bold())
                    .foregroundStyle(title == nil ? .primary : .secondary)
                    .textCase(title == nil ? nil : .uppercase)
                    .accessibilityAddTraits(title == nil ? .isHeader : [])
                Spacer()
                Button("Privacy e consensi", systemImage: "hand.raised.fill", action: showPrivacy)
                    .labelStyle(.iconOnly)
                    .font(.title3)
                    .frame(width: 48, height: 48)
                    .glassEffect(.regular.interactive(), in: .circle)
            }
            if let title {
                Text(title)
                    .font(.system(size: 40, weight: .heavy))
                    .accessibilityAddTraits(.isHeader)
            }
            if let subtitle {
                Text(subtitle)
                    .font(.title3)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.top, 12)
        .sheet(isPresented: $isShowingPrivacy) {
            PrivacyView()
        }
    }

    private func showPrivacy() {
        isShowingPrivacy = true
    }
}
