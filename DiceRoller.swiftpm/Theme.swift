import SwiftUI

/// Colors for the fantasy look: aged parchment text, gold trim, and crimson accents.
enum Theme {
    static let parchment = Color(red: 0.96, green: 0.91, blue: 0.80)
    static let muted = Color(red: 0.96, green: 0.91, blue: 0.80).opacity(0.65)
    static let gold = Color(red: 0.85, green: 0.68, blue: 0.32)
    static let crimson = Color(red: 0.62, green: 0.12, blue: 0.14)
    static let stoneTop = Color(red: 0.13, green: 0.11, blue: 0.10)
    static let stoneBottom = Color(red: 0.23, green: 0.17, blue: 0.12)
    static let cardFill = Color(red: 0.19, green: 0.14, blue: 0.10).opacity(0.92)
}

/// Dark stone-like backdrop with a torchlight glow at the top and a dim vignette.
struct StoneBackground: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Theme.stoneTop, Theme.stoneBottom],
                startPoint: .top,
                endPoint: .bottom
            )
            RadialGradient(
                colors: [Theme.gold.opacity(0.18), .clear],
                center: .top,
                startRadius: 0,
                endRadius: 420
            )
            RadialGradient(
                colors: [.clear, Color.black.opacity(0.55)],
                center: .center,
                startRadius: 200,
                endRadius: 700
            )
        }
        .ignoresSafeArea()
    }
}

/// Ornamental divider: two gold rules meeting at a centered symbol.
struct RuneDivider: View {
    var symbol: String = "sparkles"

    var body: some View {
        HStack(spacing: 10) {
            rule(from: .leading, to: .trailing)
            Image(systemName: symbol)
                .font(.caption)
                .foregroundStyle(Theme.gold)
            rule(from: .trailing, to: .leading)
        }
        .frame(maxWidth: 260)
    }

    private func rule(from start: UnitPoint, to end: UnitPoint) -> some View {
        Rectangle()
            .fill(
                LinearGradient(
                    colors: [.clear, Theme.gold.opacity(0.75)],
                    startPoint: start,
                    endPoint: end
                )
            )
            .frame(height: 1)
    }
}
