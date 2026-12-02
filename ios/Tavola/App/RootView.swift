import SwiftUI

struct RootView: View {
    @Environment(TavolaStore.self) private var store
    @State private var selectedTab = AppTab.home
    @AppStorage(ConsentKey.service) private var acceptedService = false

    var body: some View {
        TabView(selection: $selectedTab) {
            Tab("Home", systemImage: "house.fill", value: .home) {
                OggiView()
            }
            .badge(store.hasAnsweredToday ? 0 : 1)
            Tab("Eventi", systemImage: "map.fill", value: .eventi) {
                EventiView()
            }
            Tab("Io", systemImage: "person.crop.circle.fill", value: .io) {
                IoView()
            }
            .badge(store.myBookings.count)
        }
        .tint(Theme.accent)
        .preferredColorScheme(.light)
        .fullScreenCover(isPresented: .constant(!acceptedService)) {
            ConsentView()
        }
        .task {
            await store.run(address: TavolaServer.defaultAddress)
        }
    }
}

#Preview {
    RootView()
        .environment(TavolaStore())
}
