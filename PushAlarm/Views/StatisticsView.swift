import SwiftUI
import SwiftData

struct StatisticsView: View {
    @Query(sort: \WorkoutRecord.date, order: .reverse) private var records: [WorkoutRecord]

    var body: some View {
        let stats = WorkoutStatistics(records: records)

        NavigationStack {
            List {
                Section {
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                        StatTile(title: "Workouts", value: "\(stats.totalWorkouts)")
                        StatTile(title: "Day streak", value: "\(stats.streak)")
                        StatTile(title: "Push-ups", value: "\(stats.totalPushUps)")
                        StatTile(title: "Average time",
                                 value: records.isEmpty ? "–" : "\(Int(stats.averageDuration.rounded()))s")
                    }
                }
                .listRowBackground(Color.clear)
                .listRowInsets(EdgeInsets())

                Section("History") {
                    if records.isEmpty {
                        Text("Completed workouts will appear here.")
                            .foregroundStyle(.secondary)
                    }
                    ForEach(records) { record in
                        HStack {
                            Text(record.date, format: .dateTime.day().month().hour().minute())
                            Spacer()
                            Text("\(record.repetitions) reps · \(Int(record.durationSeconds.rounded()))s")
                                .foregroundStyle(.secondary)
                        }
                    }
                }
                .listRowBackground(Theme.card)
            }
            .scrollContentBackground(.hidden)
            .background(Theme.background)
            .navigationTitle("Statistics")
        }
    }
}

private struct StatTile: View {
    let title: String
    let value: String

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(value)
                .font(.system(size: 36, weight: .semibold, design: .rounded))
            Text(title)
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Theme.card, in: RoundedRectangle(cornerRadius: 20))
    }
}
