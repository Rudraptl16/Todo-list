import SwiftUI

struct CategoryChip: View {

    let category: TodoCategory

    var isSelected: Bool = false

    var body: some View {

        HStack(spacing: 6) {

            Image(
                systemName: category.icon
            )

            Text(category.rawValue)
        }
        .font(
            .system(
                size: 13,
                weight: .semibold
            )
        )
        .foregroundStyle(
            isSelected
                ? .white
                : category.color
        )
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(
            isSelected
                ? category.color
                : category.color.opacity(0.12)
        )
        .clipShape(Capsule())
    }
}
