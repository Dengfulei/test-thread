import SwiftUI

struct HomeHeroSection: View {
    let title: String
    let subtitle: String
    let features: [HomeFeatureItem]
    let heroVisible: Bool

    var body: some View {
        ZStack(alignment: .topLeading) {
            RoundedRectangle(cornerRadius: 34, style: .continuous)
                .fill(AppTheme.heroGradient)
                .overlay(
                    ZStack {
                        Circle()
                            .fill(Color.white.opacity(0.18))
                            .frame(width: 220, height: 220)
                            .blur(radius: 8)
                            .offset(x: 120, y: -40)

                        Circle()
                            .fill(Color(red: 0.12, green: 0.22, blue: 0.50).opacity(0.22))
                            .frame(width: 260, height: 260)
                            .blur(radius: 14)
                            .offset(x: 110, y: 120)
                    }
                )

            VStack(alignment: .leading, spacing: 18) {
                Text("Creative Portfolio")
                    .font(.system(.subheadline, design: .rounded).weight(.semibold))
                    .textCase(.uppercase)
                    .foregroundColor(Color.white.opacity(0.78))

                Text(title)
                    .font(.system(size: 42, weight: .bold, design: .rounded))
                    .foregroundColor(.white)

                Text(subtitle)
                    .font(.system(.body, design: .rounded))
                    .foregroundColor(Color.white.opacity(0.88))
                    .frame(maxWidth: 260, alignment: .leading)

                VStack(alignment: .leading, spacing: 12) {
                    ForEach(features) { item in
                        HStack(alignment: .top, spacing: 12) {
                            Image(systemName: item.systemImage)
                                .font(.system(size: 14, weight: .bold))
                                .foregroundColor(.white)
                                .frame(width: 28, height: 28)
                                .background(Color.white.opacity(0.18), in: Circle())

                            VStack(alignment: .leading, spacing: 3) {
                                Text(item.title)
                                    .font(.system(.headline, design: .rounded).weight(.semibold))
                                    .foregroundColor(.white)

                                Text(item.subtitle)
                                    .font(.system(.subheadline, design: .rounded))
                                    .foregroundColor(Color.white.opacity(0.82))
                            }
                        }
                    }
                }
                .padding(.top, 4)
            }
            .padding(26)
        }
        .frame(minHeight: 420)
        .shadow(color: Color.black.opacity(0.12), radius: 24, x: 0, y: 16)
        .scaleEffect(heroVisible ? 1 : 0.96)
        .opacity(heroVisible ? 1 : 0.35)
        .offset(y: heroVisible ? 0 : 18)
    }
}
