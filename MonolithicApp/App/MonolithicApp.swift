import SwiftUI

@main
struct MonolithicApp: App {
    var body: some Scene {
        WindowGroup {
            RootTabView()
        }
    }
}

struct RootTabView: View {
    var body: some View {
        TabView {
            FeedView()
                .tabItem { Label("Feed", systemImage: "square.stack") }

            NotificationsView()
                .tabItem { Label("Alerts", systemImage: "bell") }

            ProfileView()
                .tabItem { Label("Profile", systemImage: "person") }
        }
        .tint(.orange)
    }
}
