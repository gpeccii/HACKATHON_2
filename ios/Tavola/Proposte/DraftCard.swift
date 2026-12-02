import SwiftUI

/// La locandina che si compone durante la chat: ogni voce si spunta quando è pronta.
struct DraftCard: View {
    let draft: ProposalDraft
    let ready: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            ZStack(alignment: .bottomLeading) {
                Color.clear
                    .frame(height: 150)
                    .overlay {
                        Image(photo)
                            .resizable()
                            .scaledToFill()
                            .accessibilityHidden(true)
                    }
                    .overlay { LinearGradient(colors: [.clear, .black.opacity(0.75)], startPoint: .top, endPoint: .bottom) }
                    .clipped()
                VStack(alignment: .leading, spacing: 4) {
                    Text(ready ? "Proposta pronta" : "La tua proposta prende forma…")
                        .font(.subheadline.bold())
                        .foregroundStyle(.white.opacity(0.9))
                    Text(draft.title.isEmpty ? "Senza titolo" : draft.title)
                        .font(.title2.bold())
                        .foregroundStyle(.white)
                }
                .padding(18)
            }
            VStack(alignment: .leading, spacing: 12) {
                DraftField(label: "Cosa", value: draft.eventKind.map { String(localized: $0.label) } ?? "")
                DraftField(label: "Quando", value: draft.date?.formatted(.dateTime.weekday(.wide).day().month(.wide).hour().minute()) ?? "")
                DraftField(label: "Dove", value: draft.place)
                DraftField(label: "Posti", value: draft.seats > 0 ? "\(draft.seats)" : "")
                if !draft.description.isEmpty {
                    Text(draft.description)
                        .font(.body)
                        .foregroundStyle(.secondary)
                }
            }
            .padding(18)
        }
        .background(.white)
        .clipShape(.rect(cornerRadius: Theme.cornerRadius))
        .shadow(color: .black.opacity(0.08), radius: 18, y: 8)
        .animation(.spring, value: draft)
    }

    private var photo: String {
        switch draft.eventKind {
        case .carte: "carte2"
        case .camminata: "camminata"
        case .cucina: "cucina"
        case .pranzo: "cucina2"
        default: "tavolata"
        }
    }
}
