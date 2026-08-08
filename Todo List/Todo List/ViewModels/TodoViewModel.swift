import Foundation
import Combine

@MainActor
final class TodoViewModel: ObservableObject {

    enum Filter: String, CaseIterable, Identifiable {

        case all = "All"
        case active = "Active"
        case completed = "Completed"
        case overdue = "Overdue"

        var id: String {
            rawValue
        }
    }

    @Published var searchText: String = ""

    @Published var filter: Filter = .all

    @Published var category: TodoCategory? = nil

    func filteredItems(
        from items: [TodoItem]
    ) -> [TodoItem] {

        var result = items

        let query = searchText
            .trimmingCharacters(
                in: .whitespacesAndNewlines
            )

        // Search

        if !query.isEmpty {

            result = result.filter { todo in

                todo.title.localizedCaseInsensitiveContains(
                    query
                )
                ||
                todo.notes.localizedCaseInsensitiveContains(
                    query
                )
                ||
                todo.category.rawValue.localizedCaseInsensitiveContains(
                    query
                )
            }
        }

        // Status Filter

        switch filter {

        case .all:
            break

        case .active:

            result = result.filter {
                !$0.isCompleted
            }

        case .completed:

            result = result.filter {
                $0.isCompleted
            }

        case .overdue:

            result = result.filter {
                $0.isOverdue
            }
        }

        // Category Filter

        if let selectedCategory = category {

            result = result.filter {
                $0.category == selectedCategory
            }
        }

        // Sort

        result.sort { first, second in

            if first.isCompleted != second.isCompleted {
                return !first.isCompleted
            }

            if first.priority != second.priority {

                let priorityOrder: [TodoPriority: Int] = [
                    .urgent: 0,
                    .high: 1,
                    .medium: 2,
                    .low: 3
                ]

                return (
                    priorityOrder[first.priority] ?? 4
                )
                <
                (
                    priorityOrder[second.priority] ?? 4
                )
            }

            return first.createdAt > second.createdAt
        }

        return result
    }
}
