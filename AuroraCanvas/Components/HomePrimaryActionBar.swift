import SwiftUI

struct HomePrimaryActionBar: View {
    let onProfileTap: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Start with one strong page, then let the rest of the app inherit its rhythm.")
                .font(.system(.headline, design: .serif))
                .foregroundColor(AppTheme.ink)

            HStack(spacing: 12) {
                Button(action: {}) {
                    Text("开始探索")
                        .font(.system(.subheadline, design: .rounded).weight(.bold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(AppTheme.ink, in: Capsule())
                }

                Button(action: onProfileTap) {
                    Text("进入我的")
                        .font(.system(.subheadline, design: .rounded).weight(.bold))
                        .foregroundColor(AppTheme.ink)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(Color.white.opacity(0.72), in: Capsule())
                }
            }
        }
        .padding(20)
        .background(AppTheme.panel, in: RoundedRectangle(cornerRadius: 28, style: .continuous))
    }
}
