import SwiftUI

// MARK: - Fence Visualization
// A scaled side-view diagram showing fence components

struct FenceVisualization: View {
    let fenceLength: Double      // feet
    let fenceHeight: Double      // feet
    let postSpacing: Double      // feet
    let picketWidth: Double      // inches
    let picketGap: Double        // inches

    var body: some View {
        VStack(spacing: Design.Spacing.md) {
            // Header
            HStack {
                Image(systemName: "ruler.fill")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(Design.Colors.primary)

                Text("Fence Preview")
                    .font(Design.Typography.headline)
                    .foregroundStyle(Design.Colors.textPrimary)

                Spacer()

                // PRO badge
                Text("PRO")
                    .font(.system(size: 10, weight: .bold))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(
                        Capsule()
                            .fill(Design.Colors.proBadge)
                    )
            }

            // Visualization
            FenceDiagramView(
                fenceHeight: fenceHeight,
                postSpacing: postSpacing,
                picketWidth: picketWidth,
                picketGap: picketGap
            )
            .frame(height: 180)

            // Legend
            legendView
        }
        .padding(Design.Spacing.lg)
        .background(Design.Colors.cardLight)
        .clipShape(RoundedRectangle(cornerRadius: Design.Radius.xl))
        .shadow(
            color: Design.Shadows.sm.color,
            radius: Design.Shadows.sm.radius,
            x: Design.Shadows.sm.x,
            y: Design.Shadows.sm.y
        )
    }

    // MARK: - Legend
    private var legendView: some View {
        HStack(spacing: Design.Spacing.lg) {
            LegendItem(color: Design.Colors.accent, label: "Posts (4×4)")
            LegendItem(color: Design.Colors.primary.opacity(0.7), label: "Rails (2×4)")
            LegendItem(color: Design.Colors.primary.opacity(0.4), label: "Pickets (1×4)")
        }
        .font(.system(size: 11))
    }
}

// MARK: - Fence Diagram View
struct FenceDiagramView: View {
    let fenceHeight: Double
    let postSpacing: Double
    let picketWidth: Double
    let picketGap: Double

    // Show 2 sections for visualization
    private let sectionsToShow = 2

    private var railsPerSection: Int {
        fenceHeight > 6 ? 3 : 2
    }

    var body: some View {
        GeometryReader { geometry in
            let width = geometry.size.width
            let height = geometry.size.height

            ZStack(alignment: .bottom) {
                // Ground line
                Rectangle()
                    .fill(Design.Colors.accent.opacity(0.3))
                    .frame(height: 8)
                    .frame(maxWidth: .infinity)

                // Draw fence
                Canvas { context, size in
                    drawFence(context: context, size: CGSize(width: width, height: height - 8))
                }
                .frame(height: height - 8)
            }
        }
    }

    private func drawFence(context: GraphicsContext, size: CGSize) {
        let padding: CGFloat = 30
        let availableWidth = size.width - (padding * 2)
        let availableHeight = size.height - 40

        // Calculate scaling
        let totalFenceWidth = Double(sectionsToShow) * postSpacing
        let scale = availableWidth / CGFloat(totalFenceWidth)

        let postWidth: CGFloat = 10
        let postHeight = availableHeight * 0.85
        let railHeight: CGFloat = 8
        let picketWidthPx = max(CGFloat(picketWidth / 12.0) * scale, 3)
        let picketGapPx = max(CGFloat(picketGap / 12.0) * scale, 1)
        let sectionWidth = CGFloat(postSpacing) * scale

        // Ground Y position
        let groundY = size.height - 10

        // Draw order: Rails (back) -> Pickets (middle) -> Posts (front)

        // 1. Draw rails first (in back)
        for sectionIndex in 0..<sectionsToShow {
            let sectionStartX = padding + (CGFloat(sectionIndex) * sectionWidth)

            for railIndex in 0..<railsPerSection {
                let railYOffset: CGFloat
                if railsPerSection == 2 {
                    // Top and bottom rails
                    railYOffset = railIndex == 0 ? postHeight * 0.1 : postHeight * 0.9
                } else {
                    // Three rails evenly spaced
                    railYOffset = CGFloat(railIndex + 1) * (postHeight / CGFloat(railsPerSection + 1))
                }

                let railRect = CGRect(
                    x: sectionStartX + postWidth / 2,
                    y: groundY - postHeight + railYOffset - railHeight / 2,
                    width: sectionWidth - postWidth,
                    height: railHeight
                )
                context.fill(Path(railRect), with: .color(Design.Colors.primary.opacity(0.6)))
            }
        }

        // 2. Draw pickets (in middle) - they go IN FRONT of rails
        for sectionIndex in 0..<sectionsToShow {
            let sectionStartX = padding + (CGFloat(sectionIndex) * sectionWidth)

            let picketSpacing = picketWidthPx + picketGapPx
            let picketsInSection = Int((sectionWidth - postWidth) / picketSpacing)

            // Pickets extend from just below top to just above ground
            let picketTopY = groundY - postHeight + postHeight * 0.05
            let picketBottomY = groundY - postHeight * 0.05
            let picketDrawHeight = picketBottomY - picketTopY

            for picketIndex in 0..<min(picketsInSection, 25) {
                let picketX = sectionStartX + postWidth / 2 + picketGapPx + (CGFloat(picketIndex) * picketSpacing)

                let picketRect = CGRect(
                    x: picketX,
                    y: picketTopY,
                    width: picketWidthPx,
                    height: picketDrawHeight
                )
                context.fill(Path(picketRect), with: .color(Design.Colors.primary.opacity(0.35)))
            }
        }

        // 3. Draw posts last (in front)
        for i in 0...(sectionsToShow) {
            let xPos = padding + (CGFloat(i) * sectionWidth)

            let postRect = CGRect(
                x: xPos - postWidth / 2,
                y: groundY - postHeight,
                width: postWidth,
                height: postHeight
            )
            context.fill(Path(postRect), with: .color(Design.Colors.accent))
        }

        // Draw dimension label
        let labelText = Text("\(Int(postSpacing))' spacing")
            .font(.system(size: 10, weight: .medium))
            .foregroundColor(Design.Colors.textSecondary)

        context.draw(labelText, at: CGPoint(x: padding + sectionWidth / 2, y: 15))

        // Draw height label
        let heightText = Text(formatHeight(fenceHeight))
            .font(.system(size: 10, weight: .medium))
            .foregroundColor(Design.Colors.textSecondary)

        context.draw(heightText, at: CGPoint(x: size.width - 15, y: groundY - postHeight / 2))
    }

    private func formatHeight(_ height: Double) -> String {
        if height == floor(height) {
            return "\(Int(height))'"
        } else {
            return String(format: "%.1f'", height)
        }
    }
}

// MARK: - Legend Item
struct LegendItem: View {
    let color: Color
    let label: String

    var body: some View {
        HStack(spacing: 4) {
            Rectangle()
                .fill(color)
                .frame(width: 12, height: 12)
                .clipShape(RoundedRectangle(cornerRadius: 2))

            Text(label)
                .foregroundStyle(Design.Colors.textSecondary)
        }
    }
}

// MARK: - Preview
#Preview {
    VStack {
        FenceVisualization(
            fenceLength: 100,
            fenceHeight: 6,
            postSpacing: 8,
            picketWidth: 3.5,
            picketGap: 0.5
        )
    }
    .padding()
    .background(Design.Colors.backgroundLight)
}
