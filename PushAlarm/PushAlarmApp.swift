import SwiftUI
import SwiftData

@main
struct PushAlarmApp: App {
    var body: some Scene {
        WindowGroup {
            RootView()
                .preferredColorScheme(.dark)
                .tint(Theme.accent)
        }
        .modelContainer(for: [AlarmItem.self, WorkoutRecord.self])
    }
}
