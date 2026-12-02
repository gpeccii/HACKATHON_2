import SwiftUI

/// Carosello di locandine che scorre a scatti.
struct PosterCarousel: View {
    @Environment(TavolaStore.self) private var store
    let events: [TableEvent]
    let onSelect: (TableEvent) -> Void
    var height = 400.0

    var body: some View {
        ScrollView(.horizontal) {
            HStack(spacing: 14) {
                ForEach(events) { event in
                    Button { onSelect(event) } label: {
                        PosterCard(event: event, isBooked: store.booking(for: event) != nil, height: height)
                            .containerRelativeFrame(.horizontal) { width, _ in width * 0.86 }
                    }
                    .buttonStyle(.plain)
                    .scrollTransition(axis: .horizontal) { content, phase in
                        content.scaleEffect(phase.isIdentity ? 1 : 0.94)
                    }
                }
            }
            .fixedSize(horizontal: false, vertical: true)
            .scrollTargetLayout()
        }
        .scrollTargetBehavior(.viewAligned)
        .scrollIndicators(.hidden)
        .contentMargins(.horizontal, 16, for: .scrollContent)
        .padding(.horizontal, -16)
    }
}
