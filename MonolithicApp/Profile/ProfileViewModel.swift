import Foundation
import Observation

@MainActor
@Observable
final class ProfileViewModel {
    /// A shared, mutable, app-wide singleton. Convenient on day one.
    /// By month six it is the reason three features can't be built in parallel —
    /// and it is also how Notifications gets hold of the signed-in user.
    static let shared = ProfileViewModel()

    private(set) var posts: [Post] = []
    private(set) var isLoading = true
    var currentUser: User = FixtureData.signedInUser

    func load() async {
        isLoading = true
        posts = (try? await APIClient.shared.loadPosts(forHandle: currentUser.handle)) ?? []
        isLoading = false
    }
}
