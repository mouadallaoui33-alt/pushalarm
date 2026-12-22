import SwiftUI

/// Colors and shared styles, kept in one place.
enum Theme {
    static let accent = Color(red: 1.0, green: 0.27, blue: 0.23)
    static let background = Color.black
    static let card = Color(white: 0.11)
}

struct PrimaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.title3.weight(.semibold))
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 18)
            .background(Theme.accent, in: Capsule())
            .scaleEffect(configuration.isPressed ? 0.97 : 1)
            .animation(.snappy, value: configuration.isPressed)
    }
}
