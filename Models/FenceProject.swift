import SwiftUI
import SwiftData

// MARK: - Fence Project Model
@Model
final class FenceProject {
    var id: UUID
    var name: String
    var createdAt: Date
    var updatedAt: Date

    // Inputs
    var fenceLength: Double      // in feet
    var fenceHeight: Double      // in feet
    var postSpacing: Double      // in feet
    var picketWidth: Double      // in inches
    var picketGap: Double        // in inches

    // Optional cost inputs (Pro feature)
    var postCost: Double?
    var railCost: Double?
    var picketCost: Double?

    init(
        name: String = "New Project",
        fenceLength: Double = 100,
        fenceHeight: Double = 6,
        postSpacing: Double = 8,
        picketWidth: Double = 3.5,
        picketGap: Double = 0.5
    ) {
        self.id = UUID()
        self.name = name
        self.createdAt = Date()
        self.updatedAt = Date()
        self.fenceLength = fenceLength
        self.fenceHeight = fenceHeight
        self.postSpacing = postSpacing
        self.picketWidth = picketWidth
        self.picketGap = picketGap
    }
}

// MARK: - Fence Calculations
struct FenceCalculation {
    let posts: Int
    let rails: Int
    let pickets: Int

    // Post size (standard 4x4)
    let postSize: String = "4×4"

    // Rail size (standard 2x4)
    let railSize: String = "2×4"

    // Picket size based on height
    var picketSize: String

    // Cost calculation (Pro)
    var totalCost: Double?
    var postTotal: Double?
    var railTotal: Double?
    var picketTotal: Double?

    static func calculate(
        fenceLength: Double,
        fenceHeight: Double,
        postSpacing: Double,
        picketWidth: Double,
        picketGap: Double,
        postCost: Double? = nil,
        railCost: Double? = nil,
        picketCost: Double? = nil
    ) -> FenceCalculation {
        // Calculate posts (one at start, then one every postSpacing feet)
        let posts = Int(ceil(fenceLength / postSpacing)) + 1

        // Calculate rails (2 rails per section for fences under 6ft, 3 for taller)
        let sections = posts - 1
        let railsPerSection = fenceHeight > 6 ? 3 : 2
        let rails = sections * railsPerSection

        // Calculate pickets
        // Convert picket width and gap to feet
        let picketWidthFeet = picketWidth / 12.0
        let picketGapFeet = picketGap / 12.0
        let picketSpacing = picketWidthFeet + picketGapFeet
        let pickets = Int(ceil(fenceLength / picketSpacing))

        // Determine picket size based on fence height
        let picketSize = "1×4×\(Int(fenceHeight))'"

        // Calculate costs if provided
        var totalCost: Double? = nil
        var postTotal: Double? = nil
        var railTotal: Double? = nil
        var picketTotal: Double? = nil

        if let pc = postCost, let rc = railCost, let pkc = picketCost {
            postTotal = Double(posts) * pc
            railTotal = Double(rails) * rc
            picketTotal = Double(pickets) * pkc
            totalCost = (postTotal ?? 0) + (railTotal ?? 0) + (picketTotal ?? 0)
        }

        return FenceCalculation(
            posts: posts,
            rails: rails,
            pickets: pickets,
            picketSize: picketSize,
            totalCost: totalCost,
            postTotal: postTotal,
            railTotal: railTotal,
            picketTotal: picketTotal
        )
    }
}

// MARK: - Input Configuration
struct InputConfig: Identifiable {
    let id = UUID()
    let title: String
    let icon: String
    let unit: String
    let range: ClosedRange<Double>
    let step: Double

    static let fenceLength = InputConfig(
        title: "Fence Length",
        icon: "arrow.left.and.right",
        unit: "feet",
        range: 1...1000,
        step: 1
    )

    static let fenceHeight = InputConfig(
        title: "Fence Height",
        icon: "arrow.up.and.down",
        unit: "feet",
        range: 3...10,
        step: 0.5
    )

    static let postSpacing = InputConfig(
        title: "Post Spacing",
        icon: "square.split.2x1",
        unit: "feet",
        range: 4...12,
        step: 0.5
    )

    static let picketWidth = InputConfig(
        title: "Picket Width",
        icon: "rectangle.portrait",
        unit: "inches",
        range: 1...8,
        step: 0.5
    )

    static let picketGap = InputConfig(
        title: "Picket Gap",
        icon: "space",
        unit: "inches",
        range: 0...4,
        step: 0.25
    )
}
