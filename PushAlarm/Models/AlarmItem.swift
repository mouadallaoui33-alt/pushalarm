import Foundation
import SwiftData

/// One alarm saved on the phone.
/// Named "AlarmItem" because AlarmKit already has a type called "Alarm".
@Model
final class AlarmItem {
    var id: UUID
    var hour: Int
    var minute: Int
    /// Calendar weekday numbers: 1 = Sunday ... 7 = Saturday. Empty means "once".
    var repeatDays: [Int]
    var soundName: String
    var requiredPushUps: Int
    var isEnabled: Bool

    init(hour: Int,
         minute: Int,
         repeatDays: [Int] = [],
         soundName: String = AlarmSound.standard.rawValue,
         requiredPushUps: Int = 10,
         isEnabled: Bool = true) {
        self.id = UUID()
        self.hour = hour
        self.minute = minute
        self.repeatDays = repeatDays
        self.soundName = soundName
        self.requiredPushUps = requiredPushUps
        self.isEnabled = isEnabled
    }
}

/// Sound choices. The audio files are added in Phase 2.
enum AlarmSound: String, CaseIterable, Identifiable {
    case standard = "Default"
    case siren = "Siren"
    case digital = "Digital"

    var id: String { rawValue }
}
