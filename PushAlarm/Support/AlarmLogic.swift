import Foundation

extension AlarmItem {
    /// The next moment this alarm should ring, or nil if it is switched off.
    func nextFireDate(after now: Date = .now, calendar: Calendar = .current) -> Date? {
        guard isEnabled else { return nil }

        var time = DateComponents()
        time.hour = hour
        time.minute = minute

        if repeatDays.isEmpty {
            return calendar.nextDate(after: now, matching: time, matchingPolicy: .nextTime)
        }

        let candidates = repeatDays.compactMap { day -> Date? in
            var components = time
            components.weekday = day
            return calendar.nextDate(after: now, matching: components, matchingPolicy: .nextTime)
        }
        return candidates.min()
    }

    var timeText: String {
        let date = Calendar.current.date(bySettingHour: hour, minute: minute,
                                         second: 0, of: .now) ?? .now
        return date.formatted(date: .omitted, time: .shortened)
    }

    var repeatText: String {
        if repeatDays.isEmpty { return "Once" }
        if repeatDays.count == 7 { return "Every day" }
        let symbols = Calendar.current.shortWeekdaySymbols
        return repeatDays.sorted().map { symbols[$0 - 1] }.joined(separator: " ")
    }
}

/// Numbers shown on the Statistics screen.
struct WorkoutStatistics {
    let totalWorkouts: Int
    let totalPushUps: Int
    let averageDuration: Double
    let streak: Int

    init(records: [WorkoutRecord], now: Date = .now, calendar: Calendar = .current) {
        totalWorkouts = records.count
        totalPushUps = records.reduce(0) { $0 + $1.repetitions }
        averageDuration = records.isEmpty
            ? 0
            : records.reduce(0) { $0 + $1.durationSeconds } / Double(records.count)

        // Count consecutive days, ending today (or yesterday, if today is not done yet).
        let days = Set(records.map { calendar.startOfDay(for: $0.date) })
        var day = calendar.startOfDay(for: now)
        if !days.contains(day) {
            day = calendar.date(byAdding: .day, value: -1, to: day) ?? day
        }
        var count = 0
        while days.contains(day) {
            count += 1
            guard let previous = calendar.date(byAdding: .day, value: -1, to: day) else { break }
            day = calendar.startOfDay(for: previous)
        }
        streak = count
    }
}
