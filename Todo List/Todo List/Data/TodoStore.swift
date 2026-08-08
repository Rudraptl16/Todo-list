import Foundation
import Combine

@MainActor
final class TodoStore: ObservableObject {

    @Published private(set) var items: [TodoItem] = []

    private let dataManager = TodoDataManager()

    init() {
        loadItems()
    }

    // MARK: - Load

    private func loadItems() {

        let savedItems = dataManager.load()

        if savedItems.isEmpty {

            items = Self.sampleItems

            saveItems()

        } else {

            items = savedItems
        }
    }

    // MARK: - Add

    func add(_ item: TodoItem) {

        items.insert(
            item,
            at: 0
        )

        saveItems()
    }

    // MARK: - Update

    func update(_ item: TodoItem) {

        guard let index = items.firstIndex(
            where: { $0.id == item.id }
        ) else {
            return
        }

        items[index] = item

        saveItems()
    }

    // MARK: - Toggle

    func toggle(_ item: TodoItem) {

        guard let index = items.firstIndex(
            where: { $0.id == item.id }
        ) else {
            return
        }

        items[index].isCompleted.toggle()

        saveItems()
    }

    // MARK: - Delete

    func delete(_ item: TodoItem) {

        items.removeAll {
            $0.id == item.id
        }

        saveItems()
    }

    // MARK: - Delete Completed

    func deleteCompleted() {

        items.removeAll {
            $0.isCompleted
        }

        saveItems()
    }

    // MARK: - Delete All

    func deleteAll() {

        items.removeAll()

        saveItems()
    }

    // MARK: - Restore Sample Data

    func restoreSampleData() {

        items = Self.sampleItems

        saveItems()
    }

    // MARK: - Save

    private func saveItems() {

        dataManager.save(items)
    }

    // MARK: - Sample Data

    static let sampleItems: [TodoItem] = [

        TodoItem(
            title: "Complete SwiftUI Assignment",
            notes: "Finish Unit 3 and Unit 4 assignment.",
            category: .study,
            priority: .high,
            dueDate: Calendar.current.date(
                byAdding: .day,
                value: 1,
                to: Date()
            )
        ),

        TodoItem(
            title: "Build Todo List App",
            notes: "Create Home, Statistics and Settings screens.",
            category: .coding,
            priority: .urgent,
            dueDate: Calendar.current.date(
                byAdding: .day,
                value: 2,
                to: Date()
            )
        ),

        TodoItem(
            title: "Go for a walk",
            notes: "Take a 30 minute walk.",
            category: .health,
            priority: .low,
            dueDate: Date(),
            isCompleted: true
        ),

        TodoItem(
            title: "Buy groceries",
            notes: "Milk, bread, fruits and vegetables.",
            category: .shopping,
            priority: .medium,
            dueDate: Calendar.current.date(
                byAdding: .day,
                value: 3,
                to: Date()
            )
        )
    ]
}
