import SwiftUI

struct CategoryPillRow: View {
    let categories: [String]
    @Binding var selectedCategory: String

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                ForEach(categories, id: \.self) { category in
                    Button {
                        withAnimation(.spring(response: 0.38, dampingFraction: 0.86)) {
                            selectedCategory = category
                        }
                    } label: {
                        Text(category)
                            .font(.system(.subheadline, design: .rounded).weight(.semibold))
                            .foregroundColor(selectedCategory == category ? .white : AppTheme.ink)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 10)
                            .background(
                                Capsule()
                                    .fill(selectedCategory == category ? AppTheme.ink : Color.white.opacity(0.7))
                            )
                    }
                }
            }
            .padding(.vertical, 2)
        }
    }
}
