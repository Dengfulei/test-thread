import SwiftUI

struct ProfileView: View {
    @State private var isLoggedIn = true
    @State private var notificationsEnabled = true

    var body: some View {
        ZStack {
            AppTheme.shellBackground
                .ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 20) {
                    ProfileHeaderCard(
                        profile: isLoggedIn ? ProfileMockData.loggedInUser : ProfileMockData.guestUser,
                        isLoggedIn: isLoggedIn
                    )

                    ProfileStatRow(stats: isLoggedIn ? ProfileMockData.stats : [])

                    ProfileShortcutGrid(items: isLoggedIn ? ProfileMockData.shortcuts : [])

                    SettingsSectionList(
                        items: ProfileMockData.settings,
                        notificationsEnabled: $notificationsEnabled
                    )
                }
                .padding(.horizontal, 20)
                .padding(.top, 18)
                .padding(.bottom, 32)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("我的")
                    .font(.system(.headline, design: .rounded).weight(.semibold))
                    .foregroundColor(AppTheme.ink)
            }

            ToolbarItem(placement: .navigationBarTrailing) {
                Button(isLoggedIn ? "访客预览" : "登录预览") {
                    withAnimation(.spring(response: 0.45, dampingFraction: 0.86)) {
                        isLoggedIn.toggle()
                    }
                }
                .font(.system(.subheadline, design: .rounded).weight(.semibold))
                .foregroundColor(AppTheme.warmAccent)
            }
        }
    }
}
