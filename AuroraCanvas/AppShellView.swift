import SwiftUI

struct AppShellView: View {
    @State private var selectedTab: AppTab = .home

    var body: some View {
        TabView(selection: $selectedTab) {
            NavigationView {
                HomeView(selectedTab: $selectedTab)
            }
            .navigationViewStyle(.stack)
            .tabItem {
                Label("首页", systemImage: "sparkles")
            }
            .tag(AppTab.home)

            NavigationView {
                ProfileView()
            }
            .navigationViewStyle(.stack)
            .tabItem {
                Label("我的", systemImage: "person.crop.circle")
            }
            .tag(AppTab.profile)
        }
        .accentColor(AppTheme.warmAccent)
    }
}
