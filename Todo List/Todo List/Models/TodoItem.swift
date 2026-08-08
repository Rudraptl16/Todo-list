import Foundation

struct TodoItem: Identifiable, Codable, Equatable {

    let id: UUID

    var title: String

    var notes: String

    var category: TodoCategory

    var priority: TodoPriority

    var dueDate: Date?

    var isCompleted: Bool

    let createdAt: Date

    init(
        id: UUID = UUID(),
        title: String,
        notes: String = "",
        category: TodoCategory = .personal,
        priority: TodoPriority = .medium,
        dueDate: Date? = nil,
        isCompleted: Bool = false,
        createdAt: Date = Date()
    ) {
        self.id = id
        self.title = title
        self.notes = notes
        self.category = category
        self.priority = priority
        self.dueDate = dueDate
        self.isCompleted = isCompleted
        self.createdAt = createdAt
    }

    var isOverdue: Bool {

        guard let dueDate else {
            return false
        }

        return !isCompleted && dueDate < Date()
    }

    var isDueToday: Bool {

        guard let dueDate else {
            return false
        }

        return Calendar.current.isDateInToday(dueDate)
    }
}
