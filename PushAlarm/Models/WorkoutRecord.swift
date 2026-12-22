import Foundation
import SwiftData

/// One completed workout. Records are created from Phase 6 onwards.
@Model
final class WorkoutRecord {
    var date: Date
    var repetitions: Int
    var durationSeconds: Double

    init(date: Date = .now, repetitions: Int, durationSeconds: Double) {
        self.date = date
        self.repetitions = repetitions
        self.durationSeconds = durationSeconds
    }
}
