import SwiftUI

/// Active Alarm -> Camera Workout -> Success.
struct AlarmFlowView: View {
    let requiredPushUps: Int

    private enum Stage { case ringing, workout, success }

    @State private var stage = Stage.ringing
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack {
            Theme.background.ignoresSafeArea()

            switch stage {
            case .ringing:
                ActiveAlarmView(requiredPushUps: requiredPushUps) { stage = .workout }
            case .workout:
                CameraWorkoutView(requiredPushUps: requiredPushUps) { stage = .success }
            case .success:
                SuccessView(repetitions: requiredPushUps) { dismiss() }
            }
        }
        .animation(.smooth, value: stage)
        .overlay(alignment: .topTrailing) {
            #if DEBUG
            if stage != .success {
                Button("Close preview") { dismiss() }
                    .font(.footnote)
                    .padding()
            }
            #endif
        }
    }
}

struct ActiveAlarmView: View {
    let requiredPushUps: Int
    let onStart: () -> Void

    var body: some View {
        VStack(spacing: 24) {
            Spacer()
            Image(systemName: "alarm.waves.left.and.right.fill")
                .font(.system(size: 72))
                .foregroundStyle(Theme.accent)
                .symbolEffect(.pulse)

            TimelineView(.everyMinute) { timeline in
                Text(timeline.date, format: .dateTime.hour().minute())
                    .font(.system(size: 80, weight: .thin, design: .rounded))
            }

            Text("Do \(requiredPushUps) push-ups to finish your alarm.")
                .font(.title3)
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
            Spacer()

            Button("Start workout", action: onStart)
                .buttonStyle(PrimaryButtonStyle())
        }
        .padding(24)
    }
}
