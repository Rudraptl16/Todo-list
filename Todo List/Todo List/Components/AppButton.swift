import SwiftUI

struct AppButton: View {

    let title: String

    let systemImage: String?

    let action: () -> Void

    init(
        title: String,
        systemImage: String? = nil,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.systemImage = systemImage
        self.action = action
    }

    var body: some View {

        Button(action: action) {

            HStack(spacing: 8) {

                if let systemImage {

                    Image(
                        systemName: systemImage
                    )
                }

                Text(title)
            }
            .font(
                .system(
                    size: 16,
                    weight: .semibold
                )
            )
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .foregroundStyle(.white)
            .background(
                AppColors.accent
            )
            .clipShape(
                RoundedRectangle(
                    cornerRadius: 14,
                    style: .continuous
                )
            )
        }
    }
}
