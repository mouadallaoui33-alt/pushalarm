import SwiftUI
import SwiftData

/// Creates a new alarm (alarm == nil) or edits an existing one.
struct AlarmEditorView: View {
    let alarm: AlarmItem?

    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    @AppStorage("defaultPushUps") private var defaultPushUps = 10

    @State private var time = Date.now
    @State private var repeatDays: Set<Int> = []
    @State private var sound = AlarmSound.standard
    @State private var pushUps = 10

    var body: some View {
        NavigationStack {
            Form {
                DatePicker("Time", selection: $time, displayedComponents: .hourAndMinute)
                    .datePickerStyle(.wheel)
                    .labelsHidden()
                    .frame(maxWidth: .infinity)

                Section("Repeat") {
                    WeekdayPicker(selection: $repeatDays)
                }

                Section {
                    Picker("Sound", selection: $sound) {
                        ForEach(AlarmSound.allCases) { Text($0.rawValue).tag($0) }
                    }
                    Stepper("Push-ups: \(pushUps)", value: $pushUps, in: 1...50)
                } footer: {
                    Text("Sound files are added in Phase 2.")
                }

                if let alarm {
                    Button("Delete alarm", role: .destructive) {
                        context.delete(alarm)
                        dismiss()
                    }
                }
            }
            .navigationTitle(alarm == nil ? "New Alarm" : "Edit Alarm")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save", action: save)
                }
            }
            .onAppear(perform: load)
        }
    }

    private func load() {
        guard let alarm else {
            pushUps = defaultPushUps
            return
        }
        time = Calendar.current.date(bySettingHour: alarm.hour, minute: alarm.minute,
                                     second: 0, of: .now) ?? .now
        repeatDays = Set(alarm.repeatDays)
        sound = AlarmSound(rawValue: alarm.soundName) ?? .standard
        pushUps = alarm.requiredPushUps
    }

    private func save() {
        let parts = Calendar.current.dateComponents([.hour, .minute], from: time)
        let target = alarm ?? AlarmItem(hour: 0, minute: 0)
        target.hour = parts.hour ?? 0
        target.minute = parts.minute ?? 0
        target.repeatDays = repeatDays.sorted()
        target.soundName = sound.rawValue
        target.requiredPushUps = pushUps
        target.isEnabled = true
        if alarm == nil { context.insert(target) }
        dismiss()
    }
}

private struct WeekdayPicker: View {
    @Binding var selection: Set<Int>

    private let calendar = Calendar.current

    /// Weekday numbers, starting with the first day of the week for this region.
    private var orderedDays: [Int] {
        (0..<7).map { (calendar.firstWeekday - 1 + $0) % 7 + 1 }
    }

    var body: some View {
        HStack {
            ForEach(orderedDays, id: \.self) { day in
                let isOn = selection.contains(day)
                Button {
                    if isOn { selection.remove(day) } else { selection.insert(day) }
                } label: {
                    Text(calendar.veryShortWeekdaySymbols[day - 1])
                        .font(.subheadline.weight(.semibold))
                        .frame(maxWidth: .infinity, minHeight: 36)
                        .background(isOn ? Theme.accent : Color(white: 0.2), in: Circle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel(calendar.weekdaySymbols[day - 1])
                .accessibilityAddTraits(isOn ? .isSelected : [])
            }
        }
    }
}
