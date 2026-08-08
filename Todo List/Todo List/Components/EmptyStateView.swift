import SwiftUI

struct EmptyStateView: View {

    let title: String

    let message: String

    var body: some View {

        VStack(spacing: 14) {

            Image(
                systemName: "checklist"
            )
            .font(.system(size: 48))
            .foregroundStyle(
                AppColors.accent
            )

            Text(title)
                .font(
                    .system(
                        size: 20,
                        weight: .bold
                    )
                )

            Text(message)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(30)
    }
}
