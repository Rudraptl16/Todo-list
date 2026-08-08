import SwiftUI

struct DashboardHeader: View {

    let total: Int

    let completed: Int

    private var remaining: Int {
        max(total - completed, 0)
    }

    var body: some View {

        VStack(
            alignment: .leading,
            spacing: 8
        ) {

            Text(greeting)
                .font(AppTypography.title)

            Text(
                remaining == 0
                    ? "All tasks completed 🎉"
                    : "\(remaining) tasks remaining"
            )
            .font(.subheadline)
            .foregroundStyle(.secondary)
        }
    }

    private var greeting: String {

        let hour = Calendar.current.component(
            .hour,
            from: Date()
        )

        switch hour {

        case 5..<12:
            return "Good Morning 👋"

        case 12..<17:
            return "Good Afternoon 👋"

        default:
            return "Good Evening 👋"
        }
    }
}
