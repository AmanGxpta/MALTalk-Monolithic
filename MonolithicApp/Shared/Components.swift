import SwiftUI

// Shared UI, but "shared" only by convention — it lives in the same target as
// everything else, so nothing stops a feature from bypassing it, and nothing
// stops it from reaching back into a feature.

enum Theme {
    enum Palette {
        static let accent = Color(red: 0.94, green: 0.32, blue: 0.22)
        static let surface = Color(.secondarySystemGroupedBackground)
        static let canvas = Color(.systemGroupedBackground)
        static let secondaryText = Color(.secondaryLabel)
    }

    enum Spacing {
        static let xs: CGFloat = 4
        static let s: CGFloat = 8
        static let m: CGFloat = 12
        static let l: CGFloat = 16
        static let xl: CGFloat = 24
    }

    enum Radius {
        static let card: CGFloat = 14
    }
}

struct AvatarView: View {
    let symbol: String
    var size: CGFloat = 40

    var body: some View {
        Image(systemName: symbol)
            .font(.system(size: size * 0.45, weight: .semibold))
            .foregroundStyle(Theme.Palette.accent)
            .frame(width: size, height: size)
            .background(Theme.Palette.accent.opacity(0.14), in: Circle())
            .accessibilityHidden(true)
    }
}

struct CardRow<Leading: View, Content: View>: View {
    var isHighlighted: Bool = false
    @ViewBuilder let leading: Leading
    @ViewBuilder let content: Content

    var body: some View {
        HStack(alignment: .top, spacing: Theme.Spacing.m) {
            leading
            VStack(alignment: .leading, spacing: Theme.Spacing.xs) {
                content
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(Theme.Spacing.l)
        .background(Theme.Palette.surface, in: RoundedRectangle(cornerRadius: Theme.Radius.card))
        .overlay(alignment: .leading) {
            if isHighlighted {
                Rectangle()
                    .fill(Theme.Palette.accent)
                    .frame(width: 3)
                    .clipShape(RoundedRectangle(cornerRadius: Theme.Radius.card))
            }
        }
    }
}

struct MetaLabel: View {
    let text: String

    init(_ text: String) { self.text = text }

    var body: some View {
        Text(text)
            .font(.caption)
            .foregroundStyle(Theme.Palette.secondaryText)
    }
}

struct Badge: View {
    let text: String

    init(_ text: String) { self.text = text }

    var body: some View {
        Text(text)
            .font(.caption2.weight(.semibold))
            .padding(.horizontal, Theme.Spacing.s)
            .padding(.vertical, Theme.Spacing.xs)
            .background(Theme.Palette.accent.opacity(0.16), in: Capsule())
            .foregroundStyle(Theme.Palette.accent)
    }
}

struct LoadingStateView: View {
    var label: String = "Loading…"

    var body: some View {
        VStack(spacing: Theme.Spacing.m) {
            ProgressView()
            Text(label)
                .font(.footnote)
                .foregroundStyle(Theme.Palette.secondaryText)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

struct EmptyStateView: View {
    let symbol: String
    let title: String
    let message: String

    var body: some View {
        VStack(spacing: Theme.Spacing.m) {
            AvatarView(symbol: symbol, size: 64)
            Text(title).font(.headline)
            Text(message)
                .font(.subheadline)
                .foregroundStyle(Theme.Palette.secondaryText)
                .multilineTextAlignment(.center)
        }
        .padding(Theme.Spacing.xl)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
