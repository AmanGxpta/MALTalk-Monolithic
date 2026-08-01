import Foundation
import Observation

/// Textbook MVVM. There is nothing wrong with this class.
///
/// That is the point of the whole talk: MVVM is a *presentation* pattern. It
/// tells you how one screen is organised. It says nothing about how features
/// depend on each other, so it cannot stop a feature from reaching into
/// another one. Modularity is a different axis, and you need both.
@MainActor
@Observable
final class FeedViewModel {
    private(set) var posts: [Post] = []
    private(set) var isLoading = true

    func load() async {
        isLoading = true
        posts = (try? await APIClient.shared.loadFeed()) ?? []
        isLoading = false
    }
}
