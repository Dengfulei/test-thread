import SwiftUI

struct ProfileShortcutGrid: View {
    let items: [ShortcutItem]
    private let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Quick Access")
                .font(.system(.title3, design: .rounded).weight(.bold))
                .foregroundColor(AppTheme.ink)

            if items.isEmpty {
                Text("访客模式下隐藏常用功能入口。")
                    .font(.system(.subheadline, design: .rounded))
                    .foregroundColor(AppTheme.mutedInk)
                    .padding(.top, 2)
            } else {
                LazyVGrid(columns: columns, spacing: 12) {
                    ForEach(items) { item in
                        VStack(alignment: .leading, spacing: 24) {
                            Image(systemName: item.systemImage)
                                .font(.system(size: 18, weight: .bold))
                                .foregroundColor(.white)
                                .frame(width: 40, height: 40)
                                .background(item.accentColor, in: RoundedRectangle(cornerRadius: 14, style: .continuous))

                            Text(item.title)
                                .font(.system(.headline, design: .rounded).weight(.semibold))
                                .foregroundColor(AppTheme.ink)
                        }
                        .frame(maxWidth: .infinity, minHeight: 120, alignment: .topLeading)
                        .padding(18)
                        .background(Color.white, in: RoundedRectangle(cornerRadius: 24, style: .continuous))
                    }
                }
            }
        }
    }
}
