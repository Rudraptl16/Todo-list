import SwiftUI

struct StatisticsView: View {

    @EnvironmentObject private var store: TodoStore

    private var total: Int {
        store.items.count
    }

    private var completed: Int {
        store.items.filter {
            $0.isCompleted
        }.count
    }

    private var active: Int {
        store.items.filter {
            !$0.isCompleted
        }.count
    }

    private var overdue: Int {
        store.items.filter {
            $0.isOverdue
        }.count
    }

    private var progress: Double {

        guard total > 0 else {
            return 0
        }

        return Double(completed) / Double(total)
    }

    var body: some View {

        NavigationStack {

            ScrollView {

                VStack(
                    alignment: .leading,
                    spacing: 20
                ) {

                    Text("Statistics")
                        .font(AppTypography.title)

                    AppCard {

                        HStack {

                            ProgressRing(
                                progress: progress
                            )
                            .frame(
                                width: 110,
                                height: 110
                            )

                            VStack(
                                alignment: .leading,
                                spacing: 8
                            ) {

                                Text(
                                    "\(Int(progress * 100))%"
                                )
                                .font(
                                    .system(
                                        size: 28,
                                        weight: .bold
                                    )
                                )

                                Text(
                                    "Completion Rate"
                                )
                                .foregroundStyle(
                                    .secondary
                                )

                                Text(
                                    "\(completed) of \(total) completed"
                                )
                                .font(.caption)
                                .foregroundStyle(
                                    .secondary
                                )
                            }

                            Spacer()
                        }
                    }

                    LazyVGrid(
                        columns: [
                            GridItem(
                                .flexible()
                            ),
                            GridItem(
                                .flexible()
                            )
                        ],
                        spacing: 12
                    ) {

                        statisticCard(
                            title: "Total",
                            value: total,
                            icon: "checklist",
                            color: .blue
                        )

                        statisticCard(
                            title: "Completed",
                            value: completed,
                            icon: "checkmark.circle.fill",
                            color: .green
                        )

                        statisticCard(
                            title: "Active",
                            value: active,
                            icon: "circle",
                            color: .orange
                        )

                        statisticCard(
                            title: "Overdue",
                            value: overdue,
                            icon: "exclamationmark.triangle.fill",
                            color: .red
                        )
                    }

                    Text("Categories")
                        .font(AppTypography.heading)

                    ForEach(
                        TodoCategory.allCases
                    ) { category in

                        let count =
                            store.items.filter {
                                $0.category == category
                            }.count

                        if count > 0 {

                            AppCard {

                                HStack {

                                    Image(
                                        systemName:
                                            category.icon
                                    )
                                    .foregroundStyle(
                                        category.color
                                    )

                                    Text(
                                        category.rawValue
                                    )

                                    Spacer()

                                    Text(
                                        "\(count)"
                                    )
                                    .font(
                                        .system(
                                            size: 16,
                                            weight: .bold
                                        )
                                    )
                                }
                            }
                        }
                    }
                }
                .padding(16)
            }
            .background(
                AppColors.background
            )
        }
    }

    private func statisticCard(
        title: String,
        value: Int,
        icon: String,
        color: Color
    ) -> some View {

        AppCard {

            VStack(
                alignment: .leading,
                spacing: 12
            ) {

                Image(
                    systemName: icon
                )
                .font(.title2)
                .foregroundStyle(color)

                Text(
                    "\(value)"
                )
                .font(
                    .system(
                        size: 28,
                        weight: .bold
                    )
                )

                Text(title)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .frame(
                maxWidth: .infinity,
                alignment: .leading
            )
        }
    }
}
