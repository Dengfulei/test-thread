import SwiftUI

struct HomeFeatureItem: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let subtitle: String
    let systemImage: String
}

struct FeaturedItem: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let subtitle: String
    let detail: String
    let gradient: [Color]
}

struct RecommendationItem: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let tag: String
    let summary: String
}

enum HomeMockData {
    static let heroFeatures: [HomeFeatureItem] = [
        HomeFeatureItem(title: "Curated Stories", subtitle: "把首页做成一张会呼吸的海报。", systemImage: "rectangle.stack.badge.play"),
        HomeFeatureItem(title: "Quiet Motion", subtitle: "用少量动势制造层次，不靠组件堆砌。", systemImage: "sparkles.tv"),
        HomeFeatureItem(title: "Portfolio Flow", subtitle: "从作品、专题到入口，一屏屏讲清楚。", systemImage: "swatchpalette")
    ]

    static let categories: [String] = [
        "精选策展",
        "品牌视觉",
        "交互叙事",
        "作品归档"
    ]

    static let featuredItem = FeaturedItem(
        title: "Today's Curated Scene",
        subtitle: "Warm Light / Quiet Energy",
        detail: "把暖色调与清爽蓝面融合成一个稳定但有戏剧感的品牌入口，适合作为作品集首页的第一记忆点。",
        gradient: [
            Color(red: 0.95, green: 0.46, blue: 0.30),
            Color(red: 0.98, green: 0.79, blue: 0.40),
            Color(red: 0.33, green: 0.62, blue: 0.90)
        ]
    )

    static let recommendations: [RecommendationItem] = [
        RecommendationItem(title: "Canvas Notes", tag: "Edit", summary: "收集一周内最值得展开的创意片段，作为首页内容流的静态占位。"),
        RecommendationItem(title: "Motion Frames", tag: "Story", summary: "展示轻动效和排版节奏如何一起服务叙事，而不是制造噪音。"),
        RecommendationItem(title: "Archive Selects", tag: "Library", summary: "保留一个更安静的归档入口，让视觉表达和内容整理共存。")
    ]
}
