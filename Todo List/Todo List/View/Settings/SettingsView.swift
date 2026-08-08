import SwiftUI

struct SettingsView: View {

    @EnvironmentObject private var store: TodoStore

    @AppStorage("appearance")
    private var appearance = "system"

    @State private var showingDeleteConfirmation = false

    var body: some View {

        NavigationStack {

            Form {

                Section("Appearance") {

                    Picker(
                        "Theme",
                        selection: $appearance
                    ) {

                        Text("System")
                            .tag("system")

                        Text("Light")
                            .tag("light")

                        Text("Dark")
                            .tag("dark")
                    }
                }

                Section("Task Management") {

                    HStack {

                        Label(
                            "Total Tasks",
                            systemImage: "checklist"
                        )

                        Spacer()

                        Text(
                            "\(store.items.count)"
                        )
                        .foregroundStyle(
                            .secondary
                        )
                    }

                    HStack {

                        Label(
                            "Completed",
                            systemImage:
                                "checkmark.circle"
                        )

                        Spacer()

                        Text(
                            "\(store.items.filter { $0.isCompleted }.count)"
                        )
                        .foregroundStyle(
                            .secondary
                        )
                    }

                    Button {

                        store.deleteCompleted()

                    } label: {

                        Label(
                            "Delete Completed Tasks",
                            systemImage:
                                "trash"
                        )
                    }

                    Button {

                        store.restoreSampleData()

                    } label: {

                        Label(
                            "Restore Sample Data",
                            systemImage:
                                "arrow.clockwise"
                        )
                    }
                }

                Section("Danger Zone") {

                    Button(
                        role: .destructive
                    ) {

                        showingDeleteConfirmation = true

                    } label: {

                        Label(
                            "Delete All Tasks",
                            systemImage:
                                "trash.fill"
                        )
                    }
                }

                Section("About") {

                    HStack {

                        Text("Application")

                        Spacer()

                        Text("Todo List Pro")
                            .foregroundStyle(
                                .secondary
                            )
                    }

                    HStack {

                        Text("Version")

                        Spacer()

                        Text("1.0.0")
                            .foregroundStyle(
                                .secondary
                            )
                    }
                }
            }
            .navigationTitle("Settings")
            .preferredColorScheme(
                selectedColorScheme
            )
            .confirmationDialog(
                "Delete All Tasks?",
                isPresented:
                    $showingDeleteConfirmation,
                titleVisibility: .visible
            ) {

                Button(
                    "Delete All",
                    role: .destructive
                ) {

                    store.deleteAll()
                }

                Button(
                    "Cancel",
                    role: .cancel
                ) {}
            }
        }
    }

    private var selectedColorScheme: ColorScheme? {

        switch appearance {

        case "light":
            return .light

        case "dark":
            return .dark

        default:
            return nil
        }
    }
}
