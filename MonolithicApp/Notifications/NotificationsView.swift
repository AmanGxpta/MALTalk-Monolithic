import SwiftUI

struct NotificationsView: View {
    @State private var model = NotificationsViewModel()

    var body: some View {
        NavigationStack {
            Group {
                if model.isLoading {
                    LoadingStateView(label: "Loading notifications…")
                } else if model.notifications.isEmpty {
                    EmptyStateView(
                        symbol: "bell.slash.fill",
                        title: "You're all caught up",
                        message: "New notifications will show up here."
                    )
                } else {
                    ScrollView {
                        LazyVStack(spacing: Theme.Spacing.m) {
                            ForEach(model.notifications) { notification in
                                NotificationRow(notification: notification)
                                    .onTapGesture {
                                        Task { await model.markRead(notification) }
                                    }
                            }
                        }
                        .padding(Theme.Spacing.l)
                    }
                }
            }
            .background(Theme.Palette.canvas)
            .navigationTitle("Notifications")
        }
        .task { await model.load() }
    }
}

struct NotificationRow: View {
    let notification: AppNotification

    var body: some View {
        CardRow(isHighlighted: !notification.isRead) {
            AvatarView(symbol: notification.kind.symbolName)
        } content: {
            HStack(spacing: Theme.Spacing.s) {
                Text(notification.actorHandle).font(.callout.weight(.semibold))
                MetaLabel(RelativeTime.string(for: notification.receivedAt))
            }
            Text(notification.message).font(.callout)
        }
    }
}

extension AppNotification.Kind {
    var symbolName: String {
        switch self {
        case .mention: "at"
        case .like: "heart.fill"
        case .follow: "person.badge.plus"
        case .system: "gearshape.fill"
        }
    }
}

// ⚠️ SMELL 3 — this preview cannot be narrowed.
// There is only one target, so rendering this screen compiles Feed, Profile,
// Networking, the app entry point and everything else in the app.
// There is no smaller unit to build.
#Preview {
    NotificationsView()
}
