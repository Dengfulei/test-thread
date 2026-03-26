import SwiftUI

struct ProfileStatRow: View {
    let stats: [ProfileStat]

    var body: some View {
        Group {
            if stats.isEmpty {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Guest Preview")
                        .font(.system(.headline, design: .rounded).weight(.bold))
                        .foregroundColor(AppTheme.ink)
                    Text("登录后这里会显示作品、收藏和专题等个人数据概览。")
                        .font(.system(.subheadline, design: .rounded))
                        .foregroundColor(AppTheme.mutedInk)
                }
                .padding(20)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.white, in: RoundedRectangle(cornerRadius: 24, style: .continuous))
            } else {
                HStack(spacing: 12) {
                    ForEach(stats) { stat in
                        VStack(spacing: 6) {
                            Text(stat.value)
                                .font(.system(.title2, design: .rounded).weight(.bold))
                                .foregroundColor(AppTheme.ink)
                            Text(stat.title)
                                .font(.system(.subheadline, design: .rounded))
                                .foregroundColor(AppTheme.mutedInk)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(Color.white, in: RoundedRectangle(cornerRadius: 22, style: .continuous))
                    }
                }
            }
        }
    }
}
