import SwiftUI

struct ProgressRing: View {

    let progress: Double

    var body: some View {

        ZStack {

            Circle()
                .stroke(
                    Color.gray.opacity(0.15),
                    lineWidth: 12
                )

            Circle()
                .trim(
                    from: 0,
                    to: min(
                        max(progress, 0),
                        1
                    )
                )
                .stroke(
                    AppColors.accent,
                    style: StrokeStyle(
                        lineWidth: 12,
                        lineCap: .round
                    )
                )
                .rotationEffect(
                    .degrees(-90)
                )

            VStack(spacing: 2) {

                Text(
                    "\(Int(progress * 100))%"
                )
                .font(
                    .system(
                        size: 24,
                        weight: .bold
                    )
                )

                Text("Done")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .animation(
            .easeInOut,
            value: progress
        )
    }
}
