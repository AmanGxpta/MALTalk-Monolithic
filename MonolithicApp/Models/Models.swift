import Foundation

struct User: Identifiable, Hashable {
    let id: String
    let handle: String
    let displayName: String
    let avatarSymbol: String
}

struct Post: Identifiable, Hashable {
    let id: String
    let authorHandle: String
    let body: String
    let likeCount: Int
    let postedAt: Date
}

struct AppNotification: Identifiable, Hashable {
    enum Kind: String, Hashable {
        case mention, like, follow, system
    }

    let id: String
    let kind: Kind
    let actorHandle: String
    let message: String
    let receivedAt: Date
    var isRead: Bool
}

enum RelativeTime {
    static func string(for date: Date, relativeTo reference: Date = .now) -> String {
        date.formatted(
            .relative(presentation: .numeric, unitsStyle: .abbreviated)
                .locale(.autoupdatingCurrent)
        )
    }
}
