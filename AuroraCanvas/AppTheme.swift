import SwiftUI

enum AppTheme {
    static let background = LinearGradient(
        colors: [
            Color(red: 0.98, green: 0.92, blue: 0.83),
            Color(red: 0.95, green: 0.75, blue: 0.53),
            Color(red: 0.41, green: 0.64, blue: 0.90)
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    static let heroGradient = LinearGradient(
        colors: [
            Color(red: 0.95, green: 0.45, blue: 0.30),
            Color(red: 0.98, green: 0.80, blue: 0.39),
            Color(red: 0.23, green: 0.58, blue: 0.88)
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    static let shellBackground = Color(red: 0.98, green: 0.96, blue: 0.92)
    static let ink = Color(red: 0.18, green: 0.17, blue: 0.20)
    static let mutedInk = Color(red: 0.36, green: 0.35, blue: 0.39)
    static let line = Color.white.opacity(0.32)
    static let warmAccent = Color(red: 0.93, green: 0.46, blue: 0.30)
    static let goldAccent = Color(red: 0.95, green: 0.72, blue: 0.28)
    static let skyAccent = Color(red: 0.26, green: 0.61, blue: 0.89)
    static let panel = Color.white.opacity(0.78)
}
