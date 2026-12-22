import SwiftUI

struct SettingsView: View {
    @AppStorage("defaultPushUps") private var defaultPushUps = 10
    @State private var showsPreview = false

    var body: some View {
        NavigationStack {
            Form {
                Section("Workout") {
                    Stepper("Default push-ups: \(defaultPushUps)", value: $defaultPushUps, in: 1...50)
                }

                Section("Privacy") {
                    Label("PushAlarm does not upload or record camera footage.",
                          systemImage: "lock.shield.fill")
                }

                #if DEBUG
                Section("Developer") {
                    Button("Preview alarm screens") { showsPreview = true }
                }
                #endif
            }
            .scrollContentBackground(.hidden)
            .background(Theme.background)
            .navigationTitle("Settings")
            .fullScreenCover(isPresented: $showsPreview) {
                AlarmFlowView(requiredPushUps: defaultPushUps)
            }
        }
    }
}
