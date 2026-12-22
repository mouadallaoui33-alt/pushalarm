import SwiftUI

/// Layout only. The camera arrives in Phase 3, body detection in Phase 4,
/// and counting in Phase 5.
struct CameraWorkoutView: View {
    let requiredPushUps: Int
    let onComplete: () -> Void

    var body: some View {
        VStack(spacing: 20) {
            RoundedRectangle(cornerRadius: 28)
                .fill(Theme.card)
                .overlay {
                    ContentUnavailableView("Camera not connected yet",
                                           systemImage: "camera.fill",
                                           description: Text("Live preview is added in Phase 3."))
                }

            Text("0 / \(requiredPushUps)")
                .font(.system(size: 88, weight: .bold, design: .rounded))
                .monospacedDigit()
            Text("PUSH-UPS")
                .font(.headline)
                .tracking(4)
                .foregroundStyle(.secondary)

            Label("Place your phone on the floor, to your side, so your whole upper body is visible.",
                  systemImage: "iphone.gen3")
                .font(.footnote)
                .foregroundStyle(.secondary)

            #if DEBUG
            // Exists only in development builds, to preview the Success screen.
            Button("Simulate completion (debug)", action: onComplete)
                .buttonStyle(.bordered)
            #endif
        }
        .padding(24)
        .padding(.top, 24)
    }
}
