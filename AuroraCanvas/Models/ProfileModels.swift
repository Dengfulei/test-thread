import SwiftUI

struct UserProfile: Hashable {
    let avatarName: String
    let displayName: String
    let bio: String
}

struct ProfileStat: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let value: String
}

struct ShortcutItem: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let systemImage: String
    let accentColor: Color
}

enum SettingDestinationType: String, Hashable {
    case notifications
    case privacy
    case help
    case about
}

struct SettingItem: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let systemImage: String
    let destinationType: SettingDestinationType
}

enum ProfileMockData {
    static let loggedInUser = UserProfile(
        avatarName: "DF",
        displayName: "Deng Fulei",
        bio: "把灵感、结构和一点点戏剧感，做成可以长期迭代的数字作品。"
    )

    static let guestUser = UserProfile(
        avatarName: "G",
        displayName: "Guest Mode",
        bio: "以访客视角预览个人中心结构，方便后续接入登录流程。"
    )

    static let stats: [ProfileStat] = [
        ProfileStat(title: "作品", value: "18"),
        ProfileStat(title: "收藏", value: "42"),
        ProfileStat(title: "专题", value: "07")
    ]

    static let shortcuts: [ShortcutItem] = [
        ShortcutItem(title: "我的收藏", systemImage: "heart.fill", accentColor: AppTheme.warmAccent),
        ShortcutItem(title: "浏览历史", systemImage: "clock.arrow.circlepath", accentColor: AppTheme.skyAccent),
        ShortcutItem(title: "离线内容", systemImage: "arrow.down.circle.fill", accentColor: AppTheme.goldAccent),
        ShortcutItem(title: "主题偏好", systemImage: "paintpalette.fill", accentColor: Color(red: 0.53, green: 0.47, blue: 0.88))
    ]

    static let settings: [SettingItem] = [
        SettingItem(title: "通知设置", systemImage: "bell.badge.fill", destinationType: .notifications),
        SettingItem(title: "隐私与权限", systemImage: "hand.raised.fill", destinationType: .privacy),
        SettingItem(title: "帮助与反馈", systemImage: "bubble.left.and.bubble.right.fill", destinationType: .help),
        SettingItem(title: "关于应用", systemImage: "info.circle.fill", destinationType: .about)
    ]
}
