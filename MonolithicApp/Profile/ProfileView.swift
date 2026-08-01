import SwiftUI

struct ProfileView: View {
    @State private var model = ProfileViewModel.shared

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: Theme.Spacing.l) {
                    header
                    if model.isLoading {
                        LoadingStateView(label: "Loading posts…").frame(height: 160)
                    } else {
                        ForEach(model.posts) { post in
                            CardRow {
                                AvatarView(symbol: "text.quote", size: 32)
                            } content: {
                                Text(post.body).font(.callout)
                                MetaLabel(RelativeTime.string(for: post.postedAt))
                            }
                        }
                    }
                }
                .padding(Theme.Spacing.l)
            }
            .background(Theme.Palette.canvas)
            .navigationTitle("Profile")
        }
        .task { await model.load() }
    }

    private var header: some View {
        VStack(spacing: Theme.Spacing.s) {
            AvatarView(symbol: model.currentUser.avatarSymbol, size: 72)
            Text(model.currentUser.displayName).font(.title2.weight(.semibold))
            MetaLabel(model.currentUser.handle)
            Badge("\(model.posts.count) posts")
        }
        .frame(maxWidth: .infinity)
        .padding(Theme.Spacing.xl)
        .background(Theme.Palette.surface, in: RoundedRectangle(cornerRadius: Theme.Radius.card))
    }
}

#Preview {
    // Boots the whole app target just to render one screen.
    ProfileView()
}
