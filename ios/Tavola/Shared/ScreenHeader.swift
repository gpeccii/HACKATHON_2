import SwiftUI

/// Testata comune: data, titolo grande, sottotitolo, pulsante privacy.
struct ScreenHeader: View {
    @Environment(TavolaStore.self) private var store
    let title: LocalizedStringResource
    let subtitle: LocalizedStringResource
    @State private var isShowingPrivacy = false

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(Date.now, format: .dateTime.weekday(.wide).day().month(.wide))
                    .font(.subheadline.bold())
                    .foregroundStyle(.secondary)
                    .textCase(.uppercase)
                Spacer()
                if store.isOnline {
                    Label("In diretta", systemImage: "dot.radiowaves.left.and.right")
                        .font(.subheadline.bold())
                        .foregroundStyle(Theme.ok)
                }
                Button("Privacy e consensi", systemImage: "hand.raised.fill", action: showPrivacy)
                    .labelStyle(.iconOnly)
                    .font(.title3)
                    .frame(width: 48, height: 48)
                    .glassEffect(.regular.interactive(), in: .circle)
            }
            Text(title)
                .font(.system(size: 40, weight: .heavy))
                .accessibilityAddTraits(.isHeader)
            Text(subtitle)
                .font(.title3)
                .foregroundStyle(.secondary)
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
