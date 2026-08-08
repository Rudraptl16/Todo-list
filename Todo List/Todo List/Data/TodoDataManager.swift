import Foundation

final class TodoDataManager {

    private let storageKey = "todo-list-pro.items"

    func load() -> [TodoItem] {

        guard let data = UserDefaults.standard.data(
            forKey: storageKey
        ) else {
            return []
        }

        do {

            return try JSONDecoder().decode(
                [TodoItem].self,
                from: data
            )

        } catch {

            print("Todo load error:", error)

            return []
        }
    }

    func save(_ items: [TodoItem]) {

        do {

            let data = try JSONEncoder().encode(items)

            UserDefaults.standard.set(
                data,
                forKey: storageKey
            )

        } catch {

            print("Todo save error:", error)
        }
    }

    func clear() {

        UserDefaults.standard.removeObject(
            forKey: storageKey
        )
    }
}
