import SwiftUI

struct SuccessView: View {
    let repetitions: Int
    let onDone: () -> Void

    @State private var appeared = false

    var body: some View {
        VStack(spacing: 20) {
            Spacer()
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 110))
                .foregroundStyle(.green)
                .scaleEffect(appeared ? 1 : 0.3)
                .opacity(appeared ? 1 : 0)

            Text("You're up.")
                .font(.largeTitle.bold())
            Text("\(repetitions) push-ups completed")
                .foregroundStyle(.secondary)
            Spacer()

            Button("Done", action: onDone)
                .buttonStyle(PrimaryButtonStyle())
        }
        .padding(24)
        .onAppear {
            withAnimation(.bouncy(duration: 0.6)) { appeared = true }
        }
        .sensoryFeedback(.success, trigger: appeared)
    }
}
