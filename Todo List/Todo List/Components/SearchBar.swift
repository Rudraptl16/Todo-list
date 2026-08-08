import SwiftUI

struct SearchBar: View {

    @Binding var text: String

    var body: some View {

        HStack(spacing: 10) {

            Image(
                systemName: "magnifyingglass"
            )
            .foregroundStyle(.secondary)

            TextField(
                "Search tasks...",
                text: $text
            )

            if !text.isEmpty {

                Button {

                    text = ""

                } label: {

                    Image(
                        systemName: "xmark.circle.fill"
                    )
                    .foregroundStyle(.secondary)
                }
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .background(
            AppColors.secondaryBackground
        )
        .clipShape(
            RoundedRectangle(
                cornerRadius: 14,
                style: .continuous
            )
        )
    }
}
