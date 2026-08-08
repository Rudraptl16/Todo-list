import SwiftUI

struct CategoryFilterView: View {

    @Binding var selection: TodoCategory?

    var body: some View {

        ScrollView(
            .horizontal,
            showsIndicators: false
        ) {

            HStack(spacing: 8) {

                Button {

                    selection = nil

                } label: {

                    Text("All Categories")
                        .font(
                            .system(
                                size: 13,
                                weight: .semibold
                            )
                        )
                        .foregroundStyle(
                            selection == nil
                                ? .white
                                : .primary
                        )
                        .padding(
                            .horizontal,
                            12
                        )
                        .padding(
                            .vertical,
                            8
                        )
                        .background(
                            selection == nil
                                ? AppColors.accent
                                : Color.gray.opacity(0.12)
                        )
                        .clipShape(Capsule())
                }
                .buttonStyle(.plain)

                ForEach(
                    TodoCategory.allCases
                ) { category in

                    Button {

                        selection =
                            selection == category
                            ? nil
                            : category

                    } label: {

                        CategoryChip(
                            category: category,
                            isSelected:
                                selection == category
                        )
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
}
