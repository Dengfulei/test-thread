import SwiftUI

struct RecommendationCard: View {
    let item: RecommendationItem

    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            VStack(alignment: .leading, spacing: 8) {
                Text(item.tag)
                    .font(.system(.caption, design: .rounded).weight(.bold))
                    .foregroundColor(AppTheme.warmAccent)
                    .textCase(.uppercase)

                Text(item.title)
                    .font(.system(.headline, design: .rounded).weight(.semibold))
                    .foregroundColor(AppTheme.ink)

                Text(item.summary)
                    .font(.system(.subheadline, design: .rounded))
                    .foregroundColor(AppTheme.mutedInk)
            }

            Spacer(minLength: 0)

            Image(systemName: "arrow.up.right")
                .font(.system(size: 14, weight: .bold))
                .foregroundColor(AppTheme.ink.opacity(0.7))
                .padding(10)
                .background(Color.white.opacity(0.72), in: Circle())
        }
        .padding(18)
        .background(AppTheme.panel, in: RoundedRectangle(cornerRadius: 24, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .stroke(AppTheme.line, lineWidth: 1)
        )
    }
}
