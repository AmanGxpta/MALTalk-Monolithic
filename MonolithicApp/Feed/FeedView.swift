import SwiftUI

struct FeedView: View {
    @State private var model = FeedViewModel()

    var body: some View {
        NavigationStack {
            Group {
                if model.isLoading {
                    LoadingStateView(label: "Loading feed…")
                } else if model.posts.isEmpty {
                    EmptyStateView(
                        symbol: "square.stack.3d.up.slash",
                        title: "Nothing here yet",
                        message: "Posts from people you follow will appear here."
                    )
                } else {
                    ScrollView {
                        LazyVStack(spacing: Theme.Spacing.m) {
                            ForEach(model.posts) { post in
                                PostRow(post: post)
                            }
                        }
                        .padding(Theme.Spacing.l)
                    }
                }
            }
            .background(Theme.Palette.canvas)
            .navigationTitle("Feed")
        }
        .task { await model.load() }
    }
}

struct PostRow: View {
    let post: Post

    var body: some View {
        CardRow {
            AvatarView(symbol: "person.fill")
        } content: {
            HStack(spacing: Theme.Spacing.s) {
                Text(post.authorHandle).font(.callout.weight(.semibold))
                MetaLabel(RelativeTime.string(for: post.postedAt))
            }
            Text(post.body).font(.callout)
            Badge("\(post.likeCount) likes")
        }
    }
}

#Preview {
    FeedView()
}
