import SwiftUI

struct SettingsSectionList: View {
    let items: [SettingItem]
    @Binding var notificationsEnabled: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Settings")
                .font(.system(.title3, design: .rounded).weight(.bold))
                .foregroundColor(AppTheme.ink)

            VStack(spacing: 0) {
                Toggle(isOn: $notificationsEnabled) {
                    HStack(spacing: 12) {
                        Image(systemName: "bell.badge.fill")
                            .foregroundColor(AppTheme.warmAccent)
                        Text("通知提醒")
                            .foregroundColor(AppTheme.ink)
                    }
                    .font(.system(.body, design: .rounded).weight(.medium))
                }
                .padding(.horizontal, 18)
                .padding(.vertical, 16)

                Divider()

                ForEach(Array(items.enumerated()), id: \.element.id) { index, item in
                    HStack(spacing: 12) {
                        Image(systemName: item.systemImage)
                            .foregroundColor(AppTheme.skyAccent)

                        Text(item.title)
                            .font(.system(.body, design: .rounded).weight(.medium))
                            .foregroundColor(AppTheme.ink)

                        Spacer()

                        Image(systemName: "chevron.right")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(AppTheme.mutedInk.opacity(0.55))
                    }
                    .padding(.horizontal, 18)
                    .padding(.vertical, 16)

                    if index != items.count - 1 {
                        Divider()
                    }
                }
            }
            .background(Color.white, in: RoundedRectangle(cornerRadius: 24, style: .continuous))
        }
    }
}
