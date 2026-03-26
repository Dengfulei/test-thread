import SwiftUI

struct HomeView: View {
    @Binding var selectedTab: AppTab
    @State private var selectedCategory = HomeMockData.categories.first ?? ""
    @State private var heroVisible = false

    var body: some View {
        ZStack {
            AppTheme.background
                .ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 26) {
                    HomeHeroSection(
                        title: "Aurora Canvas",
                        subtitle: "把作品集首页变成一张有层次、有呼吸感的数字海报。",
                        features: HomeMockData.heroFeatures,
                        heroVisible: heroVisible
                    )

                    FeaturedCard(item: HomeMockData.featuredItem)

                    CategoryPillRow(
                        categories: HomeMockData.categories,
                        selectedCategory: $selectedCategory
                    )

                    VStack(alignment: .leading, spacing: 14) {
                        Text("Recommended")
                            .font(.system(.title3, design: .rounded).weight(.bold))
                            .foregroundColor(AppTheme.ink)

                        ForEach(filteredRecommendations) { item in
                            RecommendationCard(item: item)
                        }
                    }

                    HomePrimaryActionBar {
                        selectedTab = .profile
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 18)
                .padding(.bottom, 36)
            }
        }
        .navigationBarHidden(true)
        .onAppear {
            guard heroVisible == false else { return }
            withAnimation(.easeOut(duration: 0.7)) {
                heroVisible = true
            }
        }
    }

    private var filteredRecommendations: [RecommendationItem] {
        guard selectedCategory != "精选策展" else {
            return HomeMockData.recommendations
        }

        return HomeMockData.recommendations.enumerated().compactMap { index, item in
            index % 2 == 0 ? item : nil
        }
    }
}
