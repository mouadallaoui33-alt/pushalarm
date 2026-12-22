import SwiftUI
import SwiftData

struct RootView: View {
    var body: some View {
        TabView {
            Tab("Alarms", systemImage: "alarm.fill") {
                HomeView()
            }
            Tab("Statistics", systemImage: "chart.bar.fill") {
                StatisticsView()
            }
            Tab("Settings", systemImage: "gearshape.fill") {
                SettingsView()
            }
        }
    }
}

#Preview {
    RootView()
        .preferredColorScheme(.dark)
        .tint(Theme.accent)
        .modelContainer(for: [AlarmItem.self, WorkoutRecord.self], inMemory: true)
}
