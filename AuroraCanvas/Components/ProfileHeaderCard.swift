import SwiftUI

struct ProfileHeaderCard: View {
    let profile: UserProfile
    let isLoggedIn: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            HStack(alignment: .top) {
                ZStack {
                    Circle()
                        .fill(AppTheme.heroGradient)
                        .frame(width: 76, height: 76)

                    Text(profile.avatarName)
                        .font(.system(.title2, design: .rounded).weight(.bold))
                        .foregroundColor(.white)
                }

                Spacer()

                Button(isLoggedIn ? "编辑资料" : "立即登录") {
                }
                .font(.system(.subheadline, design: .rounded).weight(.bold))
                .foregroundColor(AppTheme.ink)
                .padding(.horizontal, 14)
                .padding(.vertical, 10)
                .background(Color.white.opacity(0.78), in: Capsule())
            }

            VStack(alignment: .leading, spacing: 6) {
                Text(profile.displayName)
                    .font(.system(.title2, design: .rounded).weight(.bold))
                    .foregroundColor(.white)

                Text(profile.bio)
                    .font(.system(.subheadline, design: .rounded))
                    .foregroundColor(Color.white.opacity(0.84))
            }
        }
        .padding(22)
        .background(AppTheme.heroGradient, in: RoundedRectangle(cornerRadius: 30, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 30, style: .continuous)
                .stroke(Color.white.opacity(0.18), lineWidth: 1)
        )
    }
}
