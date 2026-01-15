import SwiftUI

// MARK: - App Icon Preview
// Use this to preview the icon in SwiftUI or take a screenshot

struct AppIconView: View {
    let size: CGFloat

    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient(
                colors: [Color(hex: "F59E0B"), Color(hex: "D97706")],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            // Fence
            VStack(spacing: 0) {
                Spacer()

                FenceShape()
                    .fill(
                        LinearGradient(
                            colors: [.white, Color(hex: "FEF3C7")],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .shadow(color: Color(hex: "92400E").opacity(0.3), radius: 12, x: 0, y: 8)
                    .frame(width: size * 0.7, height: size * 0.55)

                // Measurement line
                HStack {
                    Rectangle()
                        .frame(width: 3, height: 16)
                    Rectangle()
                        .frame(height: 2)
                    Rectangle()
                        .frame(width: 3, height: 16)
                }
                .foregroundStyle(.white.opacity(0.6))
                .frame(width: size * 0.65)
                .padding(.top, 8)

                Spacer()
                    .frame(height: size * 0.12)
            }
        }
        .frame(width: size, height: size)
        .clipShape(RoundedRectangle(cornerRadius: size * 0.2237)) // iOS icon radius
    }
}

// MARK: - Fence Shape
struct FenceShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()

        let picketCount = 5
        let picketWidth = rect.width / CGFloat(picketCount + 1)
        let gap = picketWidth * 0.15
        let actualPicketWidth = picketWidth - gap
        let pointHeight = rect.height * 0.12
        let railHeight = rect.height * 0.06
        let railY1 = rect.height * 0.25
        let railY2 = rect.height * 0.55

        // Draw pickets
        for i in 0..<picketCount {
            let x = gap/2 + CGFloat(i) * picketWidth + gap/2

            // Pointed top picket
            path.move(to: CGPoint(x: x, y: pointHeight))
            path.addLine(to: CGPoint(x: x + actualPicketWidth/2, y: 0))
            path.addLine(to: CGPoint(x: x + actualPicketWidth, y: pointHeight))
            path.addLine(to: CGPoint(x: x + actualPicketWidth, y: rect.height))
            path.addLine(to: CGPoint(x: x, y: rect.height))
            path.closeSubpath()
        }

        // Draw horizontal rails
        let railRect1 = CGRect(x: 0, y: railY1, width: rect.width, height: railHeight)
        path.addRoundedRect(in: railRect1, cornerSize: CGSize(width: 4, height: 4))

        let railRect2 = CGRect(x: 0, y: railY2, width: rect.width, height: railHeight)
        path.addRoundedRect(in: railRect2, cornerSize: CGSize(width: 4, height: 4))

        return path
    }
}

// MARK: - Preview at different sizes
#Preview("App Icon 1024") {
    AppIconView(size: 1024)
        .frame(width: 400, height: 400)
        .scaleEffect(0.4)
}

#Preview("App Icon 180") {
    AppIconView(size: 180)
}

#Preview("App Icon 60") {
    AppIconView(size: 60)
}

// MARK: - Export Helper View
struct IconExportView: View {
    var body: some View {
        VStack(spacing: 40) {
            Text("App Icon Preview")
                .font(.title)

            AppIconView(size: 512)

            Text("Take a screenshot of this view\nor use the SVG file")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(60)
        .background(Color.gray.opacity(0.1))
    }
}

#Preview("Export View") {
    IconExportView()
}
