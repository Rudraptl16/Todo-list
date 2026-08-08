import SwiftUI

struct AddTaskView: View {

    @EnvironmentObject private var store: TodoStore

    @Environment(\.dismiss)
    private var dismiss

    private let taskToEdit: TodoItem?

    @State private var title: String

    @State private var notes: String

    @State private var category: TodoCategory

    @State private var priority: TodoPriority

    @State private var hasDueDate: Bool

    @State private var dueDate: Date

    init(
        taskToEdit: TodoItem? = nil
    ) {

        self.taskToEdit = taskToEdit

        _title = State(
            initialValue:
                taskToEdit?.title ?? ""
        )

        _notes = State(
            initialValue:
                taskToEdit?.notes ?? ""
        )

        _category = State(
            initialValue:
                taskToEdit?.category ?? .personal
        )

        _priority = State(
            initialValue:
                taskToEdit?.priority ?? .medium
        )

        _hasDueDate = State(
            initialValue:
                taskToEdit?.dueDate != nil
        )

        _dueDate = State(
            initialValue:
                taskToEdit?.dueDate
                ?? Calendar.current.date(
                    byAdding: .day,
                    value: 1,
                    to: Date()
                )
                ?? Date()
        )
    }

    private var isEditing: Bool {
        taskToEdit != nil
    }

    private var canSave: Bool {

        !title
            .trimmingCharacters(
                in: .whitespacesAndNewlines
            )
            .isEmpty
    }

    var body: some View {

        NavigationStack {

            Form {

                Section("Task") {

                    TextField(
                        "Task title",
                        text: $title
                    )

                    TextField(
                        "Notes",
                        text: $notes,
                        axis: .vertical
                    )
                    .lineLimit(
                        3...6
                    )
                }

                Section("Category") {

                    Picker(
                        "Category",
                        selection: $category
                    ) {

                        ForEach(
                            TodoCategory.allCases
                        ) { category in

                            Label(
                                category.rawValue,
                                systemImage:
                                    category.icon
                            )
                            .tag(category)
                        }
                    }
                }

                Section("Priority") {

                    Picker(
                        "Priority",
                        selection: $priority
                    ) {

                        ForEach(
                            TodoPriority.allCases
                        ) { priority in

                            Label(
                                priority.rawValue,
                                systemImage:
                                    priority.icon
                            )
                            .tag(priority)
                        }
                    }
                }

                Section("Due Date") {

                    Toggle(
                        "Set due date",
                        isOn: $hasDueDate
                    )

                    if hasDueDate {

                        DatePicker(
                            "Due",
                            selection: $dueDate
                        )
                    }
                }

                if isEditing {

                    Section {

                        Button(
                            "Delete Task",
                            role: .destructive
                        ) {

                            if let taskToEdit {

                                store.delete(
                                    taskToEdit
                                )

                                dismiss()
                            }
                        }
                    }
                }
            }
            .navigationTitle(
                isEditing
                    ? "Edit Task"
                    : "New Task"
            )
            .navigationBarTitleDisplayMode(
                .inline
            )
            .toolbar {

                ToolbarItem(
                    placement: .cancellationAction
                ) {

                    Button("Cancel") {
                        dismiss()
                    }
                }

                ToolbarItem(
                    placement: .confirmationAction
                ) {

                    Button(
                        isEditing
                            ? "Save"
                            : "Add"
                    ) {

                        saveTask()

                    }
                    .disabled(!canSave)
                }
            }
        }
    }

    private func saveTask() {

        let cleanTitle = title
            .trimmingCharacters(
                in: .whitespacesAndNewlines
            )

        let cleanNotes = notes
            .trimmingCharacters(
                in: .whitespacesAndNewlines
            )

        if let existingTask = taskToEdit {

            let updatedTask = TodoItem(
                id: existingTask.id,
                title: cleanTitle,
                notes: cleanNotes,
                category: category,
                priority: priority,
                dueDate:
                    hasDueDate
                    ? dueDate
                    : nil,
                isCompleted:
                    existingTask.isCompleted,
                createdAt:
                    existingTask.createdAt
            )

            store.update(
                updatedTask
            )

        } else {

            let newTask = TodoItem(
                title: cleanTitle,
                notes: cleanNotes,
                category: category,
                priority: priority,
                dueDate:
                    hasDueDate
                    ? dueDate
                    : nil
            )

            store.add(
                newTask
            )
        }

        dismiss()
    }
}
