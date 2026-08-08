import SwiftUI

struct HomeView: View {

    @EnvironmentObject private var store: TodoStore

    @StateObject private var viewModel =
        TodoViewModel()

    @State private var showingAddTask = false

    @State private var editingTask: TodoItem?

    private var visibleItems: [TodoItem] {

        viewModel.filteredItems(
            from: store.items
        )
    }

    private var completedCount: Int {

        store.items.filter {
            $0.isCompleted
        }.count
    }

    var body: some View {

        NavigationStack {

            ScrollView {

                VStack(
                    alignment: .leading,
                    spacing: 18
                ) {

                    DashboardHeader(
                        total: store.items.count,
                        completed: completedCount
                    )

                    ProgressCard(
                        total: store.items.count,
                        completed: completedCount
                    )

                    SearchBar(
                        text: $viewModel.searchText
                    )

                    FilterView(
                        viewModel: viewModel
                    )

                    CategoryFilterView(
                        selection: $viewModel.category
                    )

                    if visibleItems.isEmpty {

                        EmptyStateView(
                            title: "No tasks found",
                            message:
                                "Try another filter or create a new task."
                        )
                        .padding(.top, 30)

                    } else {

                        LazyVStack(
                            spacing: 10
                        ) {

                            ForEach(
                                visibleItems
                            ) { todo in

                                TodoRowView(
                                    todo: todo,
                                    onToggle: {
                                        store.toggle(todo)
                                    }
                                )
                                .contentShape(
                                    Rectangle()
                                )
                                .onTapGesture {

                                    editingTask = todo
                                }
                                .contextMenu {

                                    Button {

                                        store.toggle(todo)

                                    } label: {

                                        Label(
                                            todo.isCompleted
                                                ? "Mark Active"
                                                : "Complete",
                                            systemImage:
                                                todo.isCompleted
                                                ? "circle"
                                                : "checkmark.circle"
                                        )
                                    }

                                    Button {

                                        editingTask = todo

                                    } label: {

                                        Label(
                                            "Edit",
                                            systemImage:
                                                "pencil"
                                        )
                                    }

                                    Button(
                                        role: .destructive
                                    ) {

                                        store.delete(todo)

                                    } label: {

                                        Label(
                                            "Delete",
                                            systemImage:
                                                "trash"
                                        )
                                    }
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
            .navigationTitle("Todo")
            .toolbar {

                ToolbarItem(
                    placement: .topBarTrailing
                ) {

                    Button {

                        showingAddTask = true

                    } label: {

                        Image(
                            systemName: "plus"
                        )
                    }
                    .accessibilityLabel(
                        "Add task"
                    )
                }
            }
            .sheet(
                isPresented: $showingAddTask
            ) {

                AddTaskView()
            }
            .sheet(
                item: $editingTask
            ) { task in

                AddTaskView(
                    taskToEdit: task
                )
            }
        }
    }
}
