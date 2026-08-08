import SwiftUI

struct MainTabView: View {

    var body: some View {

        TabView {

            HomeView()
                .tabItem {

                    Label(
                        "Tasks",
                        systemImage: "checklist"
                    )
                }

            StatisticsView()
                .tabItem {

                    Label(
                        "Statistics",
                        systemImage:
                            "chart.bar.fill"
                    )
                }

            SettingsView()
                .tabItem {

                    Label(
                        "Settings",
                        systemImage:
                            "gearshape.fill"
                    )
                }
        }
        .tint(
            AppColors.accent
        )
    }
}
