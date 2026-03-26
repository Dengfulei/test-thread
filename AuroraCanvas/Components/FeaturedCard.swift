import SwiftUI

struct FeaturedCard: View {
    let item: FeaturedItem

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Today's Spotlight")
                .font(.system(.caption, design: .rounded).weight(.bold))
                .foregroundColor(Color.white.opacity(0.76))
                .textCase(.uppercase)

            Text(item.title)
                .font(.system(.title2, design: .rounded).weight(.bold))
                .foregroundColor(.white)

            Text(item.subtitle)
                .font(.system(.headline, design: .rounded))
                .foregroundColor(Color.white.opacity(0.9))

            Text(item.detail)
                .font(.system(.subheadline, design: .rounded))
                .foregroundColor(Color.white.opacity(0.8))
                .fixedSize(horizontal: false, vertical: true)

            HStack {
                Capsule()
                    .fill(Color.white.opacity(0.92))
                    .frame(width: 80, height: 10)

                Capsule()
                    .fill(Color.white.opacity(0.45))
                    .frame(width: 34, height: 10)

                Spacer()
            }
        }
        .padding(24)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            LinearGradient(colors: item.gradient, startPoint: .topLeading, endPoint: .bottomTrailing)
        )
        .clipShape(RoundedRectangle(cornerRadius: 30, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 30, style: .continuous)
                .stroke(Color.white.opacity(0.18), lineWidth: 1)
        )
    }
}
