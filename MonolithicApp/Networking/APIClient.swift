import Foundation

/// A concrete class with a global access point.
///
/// Nothing here is *bad code* — it works, it's readable, it's what most apps
/// have. The problem is that every view can reach it, so every view is
/// welded to it. There is no protocol to substitute in a test or a preview.
final class APIClient: Sendable {
    static let shared = APIClient()

    private let latency: Duration = .milliseconds(350)

    private init() {}

    func loadFeed() async throws -> [Post] {
        try await Task.sleep(for: latency)
        return FixtureData.posts
    }

    func loadPosts(forHandle handle: String) async throws -> [Post] {
        try await Task.sleep(for: latency)
        return FixtureData.posts.filter { $0.authorHandle == handle }
    }

    func loadNotifications(forUserID userID: String) async throws -> [AppNotification] {
        try await Task.sleep(for: latency)
        return FixtureData.notifications
    }

    func markRead(notificationID: String) async throws {
        try await Task.sleep(for: .milliseconds(80))
    }
}

enum FixtureData {
    static let signedInUser = User(
        id: "u-1",
        handle: "@ada",
        displayName: "Ada Lovelace",
        avatarSymbol: "person.fill"
    )

    static let posts: [Post] = [
        Post(id: "p-1", authorHandle: "@ada", body: "Split the app into five modules this week. Previews build in under a second now.", likeCount: 128, postedAt: .now.addingTimeInterval(-1_800)),
        Post(id: "p-2", authorHandle: "@grace", body: "Reminder: a protocol in a lower layer is cheaper than a merge conflict.", likeCount: 64, postedAt: .now.addingTimeInterval(-7_200)),
        Post(id: "p-3", authorHandle: "@ada", body: "Dependency direction is the architecture. Everything else is detail.", likeCount: 302, postedAt: .now.addingTimeInterval(-21_600)),
        Post(id: "p-4", authorHandle: "@linus", body: "If two features need the same thing, that thing belongs one layer down.", likeCount: 91, postedAt: .now.addingTimeInterval(-43_200))
    ]

    static let notifications: [AppNotification] = [
        AppNotification(id: "n-1", kind: .mention, actorHandle: "@grace", message: "mentioned you in a thread about module boundaries", receivedAt: .now.addingTimeInterval(-600), isRead: false),
        AppNotification(id: "n-2", kind: .like, actorHandle: "@linus", message: "liked your post about dependency direction", receivedAt: .now.addingTimeInterval(-3_600), isRead: false),
        AppNotification(id: "n-3", kind: .follow, actorHandle: "@margaret", message: "started following you", receivedAt: .now.addingTimeInterval(-18_000), isRead: true),
        AppNotification(id: "n-4", kind: .system, actorHandle: "Pulse", message: "Your weekly build report is ready", receivedAt: .now.addingTimeInterval(-86_400), isRead: true)
    ]
}
