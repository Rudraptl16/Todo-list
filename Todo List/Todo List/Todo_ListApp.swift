import SwiftUI

@main
struct TodoListApp: App {

    @StateObject private var store = TodoStore()

    var body: some Scene {
        WindowGroup {
            MainTabView()
                .environmentObject(store)
        }
    }
}
