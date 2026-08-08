import SwiftUI

struct ProgressCard: View {

    let total: Int

    let completed: Int

    private var progress: Double {

        guard total > 0 else {
            return 0
        }

        return Double(completed) / Double(total)
    }

    var body: some View {

        AppCard {

            HStack(spacing: 20) {

                ProgressRing(
                    progress: progress
                )
                .frame(
                    width: 100,
                    height: 100
                )

                VStack(
                    alignment: .leading,
                    spacing: 8
                ) {

                    Text("Your Progress")
                        .font(
                            .system(
                                size: 18,
                                weight: .bold
                            )
                        )

                    Text(
                        "\(completed) of \(total) tasks completed"
                    )
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                    Text(
                        progress >= 1
                            ? "Excellent work! 🎉"
                            : "Keep going! 💪"
                    )
                    .font(
                        .system(
                            size: 14,
                            weight: .semibold
                        )
                    )
                    .foregroundStyle(
                        AppColors.accent
                    )
                }

                Spacer()
            }
        }
    }
}
