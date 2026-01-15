import SwiftUI

// MARK: - Design System
// "Warm Minimalism" - Modern, friendly, premium feel

enum Design {

    // MARK: - Colors
    enum Colors {
        // Primary - Warm amber/orange
        static let primary = Color(hex: "F59E0B")
        static let primaryDark = Color(hex: "D97706")

        // Accent - Deep wood brown
        static let accent = Color(hex: "78350F")
        static let accentLight = Color(hex: "92400E")

        // Backgrounds
        static let backgroundLight = Color(hex: "FFFBEB") // Warm off-white
        static let backgroundDark = Color(hex: "1C1917")  // Warm dark

        // Cards
        static let cardLight = Color.white
        static let cardDark = Color(hex: "292524")

        // Text
        static let textPrimary = Color(hex: "1C1917")
        static let textSecondary = Color(hex: "78716C")
        static let textLight = Color.white

        // Success/Results
        static let success = Color(hex: "10B981")

        // Pro badge
        static let proBadge = LinearGradient(
            colors: [Color(hex: "F59E0B"), Color(hex: "EF4444")],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }

    // MARK: - Typography
    enum Typography {
        static let largeTitle = Font.system(size: 34, weight: .bold, design: .rounded)
        static let title = Font.system(size: 28, weight: .bold, design: .rounded)
        static let title2 = Font.system(size: 22, weight: .semibold, design: .rounded)
        static let headline = Font.system(size: 17, weight: .semibold, design: .rounded)
        static let body = Font.system(size: 17, weight: .regular, design: .rounded)
        static let callout = Font.system(size: 16, weight: .regular, design: .rounded)
        static let caption = Font.system(size: 12, weight: .medium, design: .rounded)

        // Special - Large numbers in inputs
        static let inputNumber = Font.system(size: 48, weight: .bold, design: .rounded)
        static let resultNumber = Font.system(size: 24, weight: .bold, design: .rounded)
    }

    // MARK: - Spacing
    enum Spacing {
        static let xs: CGFloat = 4
        static let sm: CGFloat = 8
        static let md: CGFloat = 16
        static let lg: CGFloat = 24
        static let xl: CGFloat = 32
        static let xxl: CGFloat = 48
    }

    // MARK: - Corner Radius
    enum Radius {
        static let sm: CGFloat = 8
        static let md: CGFloat = 12
        static let lg: CGFloat = 16
        static let xl: CGFloat = 24
        static let full: CGFloat = 9999
    }

    // MARK: - Shadows
    enum Shadows {
        static let sm = ShadowStyle(color: .black.opacity(0.05), radius: 4, x: 0, y: 2)
        static let md = ShadowStyle(color: .black.opacity(0.1), radius: 8, x: 0, y: 4)
        static let lg = ShadowStyle(color: .black.opacity(0.15), radius: 16, x: 0, y: 8)
    }

    // MARK: - Animation
    enum Animation {
        static let quick = SwiftUI.Animation.easeOut(duration: 0.2)
        static let normal = SwiftUI.Animation.easeInOut(duration: 0.3)
        static let smooth = SwiftUI.Animation.spring(response: 0.4, dampingFraction: 0.8)
        static let bouncy = SwiftUI.Animation.spring(response: 0.5, dampingFraction: 0.6)
    }
}

// MARK: - Shadow Style Helper
struct ShadowStyle {
    let color: Color
    let radius: CGFloat
    let x: CGFloat
    let y: CGFloat
}

// MARK: - Color Hex Extension
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

// MARK: - View Extensions
extension View {
    func cardStyle() -> some View {
        self
            .background(Design.Colors.cardLight)
            .clipShape(RoundedRectangle(cornerRadius: Design.Radius.lg))
            .shadow(
                color: Design.Shadows.md.color,
                radius: Design.Shadows.md.radius,
                x: Design.Shadows.md.x,
                y: Design.Shadows.md.y
            )
    }

    func inputCardStyle() -> some View {
        self
            .padding(Design.Spacing.md)
            .background(Design.Colors.cardLight)
            .clipShape(RoundedRectangle(cornerRadius: Design.Radius.lg))
            .shadow(
                color: Design.Shadows.sm.color,
                radius: Design.Shadows.sm.radius,
                x: Design.Shadows.sm.x,
                y: Design.Shadows.sm.y
            )
    }
}
