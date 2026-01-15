import SwiftUI

// MARK: - Result Card Component
// Shows calculated materials with animated numbers

struct ResultCard: View {
    let calculation: FenceCalculation
    let isPro: Bool
    let onUnlockPro: () -> Void

    @State private var isAnimated = false

    var body: some View {
        VStack(spacing: Design.Spacing.md) {
            // Header
            HStack {
                Image(systemName: "sparkles")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(Design.Colors.success)

                Text("You'll Need")
                    .font(Design.Typography.title2)
                    .foregroundStyle(Design.Colors.textPrimary)

                Spacer()
            }

            // Material List
            VStack(spacing: Design.Spacing.sm) {
                MaterialRow(
                    icon: "square.grid.3x3.topleft.filled",
                    label: "Posts",
                    count: calculation.posts,
                    size: calculation.postSize,
                    isAnimated: isAnimated
                )

                MaterialRow(
                    icon: "rectangle.split.3x1",
                    label: "Rails",
                    count: calculation.rails,
                    size: calculation.railSize,
                    isAnimated: isAnimated
                )

                MaterialRow(
                    icon: "rectangle.portrait.fill",
                    label: "Pickets",
                    count: calculation.pickets,
                    size: calculation.picketSize,
                    isAnimated: isAnimated
                )
            }

            Divider()
                .padding(.vertical, Design.Spacing.xs)

            // Cost Estimation (Pro Feature)
            if isPro, let total = calculation.totalCost {
                CostBreakdown(calculation: calculation)
            } else {
                ProUpgradeButton(action: onUnlockPro)
            }
        }
        .padding(Design.Spacing.lg)
        .background(
            RoundedRectangle(cornerRadius: Design.Radius.xl)
                .fill(Design.Colors.cardLight)
                .shadow(
                    color: Design.Shadows.lg.color,
                    radius: Design.Shadows.lg.radius,
                    x: Design.Shadows.lg.x,
                    y: Design.Shadows.lg.y
                )
        )
        .onAppear {
            withAnimation(Design.Animation.smooth.delay(0.2)) {
                isAnimated = true
            }
        }
        .onChange(of: calculation.posts) { _, _ in
            triggerAnimation()
        }
    }

    private func triggerAnimation() {
        isAnimated = false
        withAnimation(Design.Animation.smooth.delay(0.1)) {
            isAnimated = true
        }
    }
}

// MARK: - Material Row
struct MaterialRow: View {
    let icon: String
    let label: String
    let count: Int
    let size: String
    let isAnimated: Bool

    var body: some View {
        HStack(spacing: Design.Spacing.md) {
            // Icon
            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundStyle(Design.Colors.primary)
                .frame(width: 32)

            // Label
            Text(label)
                .font(Design.Typography.body)
                .foregroundStyle(Design.Colors.textSecondary)

            Spacer()

            // Count
            Text("\(isAnimated ? count : 0)")
                .font(Design.Typography.resultNumber)
                .foregroundStyle(Design.Colors.textPrimary)
                .contentTransition(.numericText(value: Double(count)))
                .animation(Design.Animation.smooth, value: isAnimated)

            // Size
            Text("(\(size))")
                .font(Design.Typography.caption)
                .foregroundStyle(Design.Colors.textSecondary)
                .frame(width: 70, alignment: .leading)
        }
        .padding(.vertical, Design.Spacing.xs)
    }
}

// MARK: - Cost Breakdown (Pro)
struct CostBreakdown: View {
    let calculation: FenceCalculation

    var body: some View {
        VStack(spacing: Design.Spacing.sm) {
            HStack {
                Text("Estimated Cost")
                    .font(Design.Typography.headline)
                    .foregroundStyle(Design.Colors.textPrimary)

                Spacer()

                if let total = calculation.totalCost {
                    Text("$\(total, specifier: "%.2f")")
                        .font(Design.Typography.title2)
                        .foregroundStyle(Design.Colors.success)
                }
            }

            // Breakdown
            if let postTotal = calculation.postTotal {
                CostRow(label: "Posts", amount: postTotal)
            }
            if let railTotal = calculation.railTotal {
                CostRow(label: "Rails", amount: railTotal)
            }
            if let picketTotal = calculation.picketTotal {
                CostRow(label: "Pickets", amount: picketTotal)
            }
        }
    }
}

struct CostRow: View {
    let label: String
    let amount: Double

    var body: some View {
        HStack {
            Text(label)
                .font(Design.Typography.caption)
                .foregroundStyle(Design.Colors.textSecondary)

            Spacer()

            Text("$\(amount, specifier: "%.2f")")
                .font(Design.Typography.caption)
                .foregroundStyle(Design.Colors.textSecondary)
        }
    }
}

// MARK: - Pro Upgrade Button
struct ProUpgradeButton: View {
    let action: () -> Void
    @State private var isPressed = false

    var body: some View {
        Button(action: {
            HapticManager.shared.impact(.medium)
            action()
        }) {
            HStack(spacing: Design.Spacing.sm) {
                Image(systemName: "lock.fill")
                    .font(.system(size: 14, weight: .semibold))

                Text("Unlock Cost Estimates")
                    .font(Design.Typography.headline)

                Spacer()

                Text("PRO")
                    .font(Design.Typography.caption)
                    .fontWeight(.bold)
                    .padding(.horizontal, Design.Spacing.sm)
                    .padding(.vertical, Design.Spacing.xs)
                    .background(
                        Capsule()
                            .fill(Color.white.opacity(0.2))
                    )
            }
            .foregroundStyle(.white)
            .padding(Design.Spacing.md)
            .background(
                RoundedRectangle(cornerRadius: Design.Radius.md)
                    .fill(Design.Colors.proBadge)
            )
        }
        .buttonStyle(.plain)
        .scaleEffect(isPressed ? 0.98 : 1)
        .animation(Design.Animation.quick, value: isPressed)
    }
}

// MARK: - Preview
#Preview {
    let calc = FenceCalculation.calculate(
        fenceLength: 100,
        fenceHeight: 6,
        postSpacing: 8,
        picketWidth: 3.5,
        picketGap: 0.5
    )

    return VStack {
        ResultCard(calculation: calc, isPro: false, onUnlockPro: {})
        ResultCard(calculation: FenceCalculation.calculate(
            fenceLength: 100,
            fenceHeight: 6,
            postSpacing: 8,
            picketWidth: 3.5,
            picketGap: 0.5,
            postCost: 12.99,
            railCost: 5.99,
            picketCost: 2.49
        ), isPro: true, onUnlockPro: {})
    }
    .padding()
    .background(Design.Colors.backgroundLight)
}
