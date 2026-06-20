import SwiftUI

/// Minimalistic design system — cool blue accent on a neutral, airy palette.
enum Theme {
    // Palette
    static let bg = Color(hex: 0xF6F7F9)
    static let surface = Color.white
    static let primaryText = Color(hex: 0x16181C)
    static let secondaryText = Color(hex: 0x7A828C)
    static let accent = Color(hex: 0x2F6BFF)
    static let accentSoft = Color(hex: 0xEAF1FF)
    static let separator = Color(hex: 0xEDEFF2)
    static let success = Color(hex: 0x2BB673)
    static let warning = Color(hex: 0xF5A623)
    static let danger = Color(hex: 0xE5484D)

    // Geometry
    static let cardRadius: CGFloat = 22
    static let controlRadius: CGFloat = 14
    static let pad: CGFloat = 16

    // Shadow
    static let shadow = Color.black.opacity(0.05)
}

extension Color {
    init(hex: UInt, alpha: Double = 1) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255,
            opacity: alpha
        )
    }
}

// MARK: - Reusable building blocks

/// Soft white card container.
struct Card<Content: View>: View {
    var padding: CGFloat = Theme.pad
    @ViewBuilder var content: Content

    var body: some View {
        content
            .padding(padding)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Theme.surface)
            .clipShape(RoundedRectangle(cornerRadius: Theme.cardRadius, style: .continuous))
            .shadow(color: Theme.shadow, radius: 14, x: 0, y: 6)
    }
}

struct PrimaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(.body, design: .rounded).weight(.semibold))
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(Theme.accent)
            .foregroundStyle(.white)
            .clipShape(RoundedRectangle(cornerRadius: Theme.controlRadius, style: .continuous))
            .opacity(configuration.isPressed ? 0.85 : 1)
    }
}

/// Compact metric tile used on the dashboard grid.
struct StatCard: View {
    let icon: String
    let value: String
    let label: String
    var tint: Color = Theme.accent

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Image(systemName: icon)
                .font(.system(size: 17, weight: .semibold))
                .foregroundStyle(tint)
                .frame(width: 40, height: 40)
                .background(tint.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            Text(value)
                .font(.system(.title2, design: .rounded).weight(.bold))
                .foregroundStyle(Theme.primaryText)
            Text(label)
                .font(.footnote)
                .foregroundStyle(Theme.secondaryText)
        }
        .padding(Theme.pad)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Theme.surface)
        .clipShape(RoundedRectangle(cornerRadius: Theme.cardRadius, style: .continuous))
        .shadow(color: Theme.shadow, radius: 14, x: 0, y: 6)
    }
}
