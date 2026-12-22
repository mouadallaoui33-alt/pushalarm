import SwiftUI
import SwiftData

struct HomeView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: [SortDescriptor(\AlarmItem.hour), SortDescriptor(\AlarmItem.minute)])
    private var alarms: [AlarmItem]

    @State private var isAdding = false
    @State private var editing: AlarmItem?

    var body: some View {
        NavigationStack {
            List {
                Section {
                    NextAlarmCard(alarms: alarms)
                } footer: {
                    Text("Development build: alarms are saved but will not ring until Phase 2.")
                        .foregroundStyle(.yellow)
                }
                .listRowBackground(Theme.card)

                if !alarms.isEmpty {
                    Section("Your alarms") {
                        ForEach(alarms) { alarm in
                            AlarmRow(alarm: alarm) { editing = alarm }
                                .swipeActions {
                                    Button("Delete", role: .destructive) {
                                        context.delete(alarm)
                                    }
                                }
                        }
                    }
                    .listRowBackground(Theme.card)
                }
            }
            .scrollContentBackground(.hidden)
            .background(Theme.background)
            .navigationTitle("PushAlarm")
            .toolbar {
                Button("Add alarm", systemImage: "plus") { isAdding = true }
            }
            .sheet(isPresented: $isAdding) {
                AlarmEditorView(alarm: nil)
            }
            .sheet(item: $editing) { alarm in
                AlarmEditorView(alarm: alarm)
            }
        }
    }
}

private struct NextAlarmCard: View {
    let alarms: [AlarmItem]

    var body: some View {
        // Redraws every minute so the card stays correct.
        TimelineView(.everyMinute) { timeline in
            let next = alarms
                .compactMap { alarm in
                    alarm.nextFireDate(after: timeline.date).map { (alarm: alarm, date: $0) }
                }
                .min { $0.date < $1.date }

            VStack(alignment: .leading, spacing: 8) {
                Label("Next alarm", systemImage: "bell.fill")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(Theme.accent)

                if let next {
                    Text(next.alarm.timeText)
                        .font(.system(size: 64, weight: .thin, design: .rounded))
                        .contentTransition(.numericText())
                    Text("\(next.date.formatted(.dateTime.weekday(.wide))) · \(next.alarm.requiredPushUps) push-ups")
                        .foregroundStyle(.secondary)
                } else {
                    Text("No alarm set")
                        .font(.largeTitle.weight(.light))
                    Text("Tap + to create one.")
                        .foregroundStyle(.secondary)
                }
            }
            .padding(.vertical, 12)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}

private struct AlarmRow: View {
    @Bindable var alarm: AlarmItem
    let onEdit: () -> Void

    var body: some View {
        HStack {
            Button(action: onEdit) {
                VStack(alignment: .leading) {
                    Text(alarm.timeText)
                        .font(.system(size: 40, weight: .light, design: .rounded))
                    Text("\(alarm.repeatText) · \(alarm.requiredPushUps) push-ups")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)

            Toggle("Enabled", isOn: $alarm.isEnabled)
                .labelsHidden()
        }
        .opacity(alarm.isEnabled ? 1 : 0.5)
        .animation(.easeInOut, value: alarm.isEnabled)
    }
}
