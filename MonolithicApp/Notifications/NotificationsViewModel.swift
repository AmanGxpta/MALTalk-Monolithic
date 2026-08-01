import Foundation
import Observation

/// This is correct MVVM. View has no logic, view model owns the state.
/// It is still the most coupled type in the app — and MVVM did nothing to
/// prevent that, because coupling is not what MVVM is for.
@MainActor
@Observable
final class NotificationsViewModel {

    // ⚠️ SMELL 1 — a concrete type, not a protocol.
    // There is no seam here. To test this view model you need the real
    // API client. To preview it you need the real API client.
    private let api = APIClient.shared

    // ⚠️ SMELL 2 — a feature reaching into another feature.
    // Notifications needs the signed-in user, and Profile happens to have
    // one, so it just... takes it. Notifications now cannot compile,
    // preview, or ship without Profile.
    private let profile = ProfileViewModel.shared

    private(set) var notifications: [AppNotification] = []
    private(set) var isLoading = true

    var unreadCount: Int {
        notifications.filter { !$0.isRead }.count
    }

    func load() async {
        isLoading = true
        let userID = profile.currentUser.id
        notifications = (try? await api.loadNotifications(forUserID: userID)) ?? []
        isLoading = false
    }

    func markRead(_ notification: AppNotification) async {
        try? await api.markRead(notificationID: notification.id)
        guard let index = notifications.firstIndex(where: { $0.id == notification.id }) else { return }
        notifications[index].isRead = true
    }
}
