import SwiftUI

/// Stato di una proposta come linea del tempo: inviata → valutata dall'IA → decisa.
struct ProposalCard: View {
    let proposal: Proposal

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 12) {
                if let kind = proposal.eventKind {
                    EventIcon(kind: kind, size: 44)
                }
                VStack(alignment: .leading, spacing: 2) {
                    Text(proposal.title).font(.headline)
                    Text(proposal.place).font(.subheadline).foregroundStyle(.secondary)
                }
            }
            HStack(spacing: 0) {
                TimelineStep(title: "Inviata", done: true, isLast: false)
                TimelineStep(title: "Parere IA", done: proposal.review != nil, isLast: false)
                TimelineStep(title: proposal.status == "rifiutata" ? "Non approvata" : "Approvata", done: proposal.isDecided, isLast: true, failed: proposal.status == "rifiutata")
            }
            if let review = proposal.review, !proposal.isDecided {
                VStack(alignment: .leading, spacing: 4) {
                    Label { Text(review.label) } icon: { Image(systemName: "sparkles") }
                        .font(.subheadline.bold())
                    if !review.suggestion.isEmpty {
                        Text(review.suggestion).font(.subheadline).foregroundStyle(.secondary)
                    }
                }
            }
            if proposal.status == "approvata" {
                Label("È nell'app: i vicini possono prenotare", systemImage: "checkmark.seal.fill")
                    .font(.subheadline.bold())
                    .foregroundStyle(Theme.ok)
            }
        }
        .card()
        .accessibilityElement(children: .combine)
    }
}
