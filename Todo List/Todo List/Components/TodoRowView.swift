import SwiftUI

struct TodoRowView: View {

    let todo: TodoItem

    let onToggle: () -> Void

    var body: some View {

        HStack(spacing: 14) {

            Button {

                onToggle()

            } label: {

                Image(
                    systemName:
                        todo.isCompleted
                        ? "checkmark.circle.fill"
                        : "circle"
                )
                .font(
                    .system(size: 28)
                )
                .foregroundStyle(
                    todo.isCompleted
                        ? .green
                        : todo.category.color
                )
            }
            .buttonStyle(.plain)

            VStack(
                alignment: .leading,
                spacing: 8
            ) {

                Text(todo.title)
                    .font(
                        .system(
                            size: 16,
                            weight: .semibold
                        )
                    )
                    .strikethrough(
                        todo.isCompleted
                    )
                    .foregroundStyle(
                        todo.isCompleted
                            ? .secondary
                            : .primary
                    )
                    .lineLimit(2)

                if !todo.notes.isEmpty {

                    Text(todo.notes)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                }

                HStack(spacing: 8) {

                    // Category

                    HStack(spacing: 4) {

                        Image(
                            systemName:
                                todo.category.icon
                        )

                        Text(
                            todo.category.rawValue
                        )
                    }
                    .font(.caption2)
                    .foregroundStyle(
                        todo.category.color
                    )

                    // Priority

                    HStack(spacing: 4) {

                        Image(
                            systemName:
                                todo.priority.icon
                        )

                        Text(
                            todo.priority.rawValue
                        )
                    }
                    .font(
                        .caption2
                    )
                    .foregroundStyle(
                        todo.priority.color
                    )

                    // Due Date

                    if let dueDate = todo.dueDate {

                        HStack(spacing: 4) {

                            Image(
                                systemName:
                                    "calendar"
                            )

                            Text(
                                dueDate.formatted(
                                    date: .abbreviated,
                                    time: .omitted
                                )
                            )
                        }
                        .font(.caption2)
                        .foregroundStyle(
                            todo.isOverdue
                                ? .red
                                : .secondary
                        )
                    }
                }
            }

            Spacer()
        }
        .padding(16)
        .background(
            AppColors.card
        )
        .clipShape(
            RoundedRectangle(
                cornerRadius: 18,
                style: .continuous
            )
        )
    }
}
