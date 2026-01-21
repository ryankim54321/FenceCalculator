import Foundation

// MARK: - App Configuration
// Central place for app URLs and constants

enum AppConfig {
    // MARK: - URLs
    static let githubUsername = "ryankim54321"
    static let repoName = "FenceCalculator"

    static var privacyPolicyURL: URL {
        URL(string: "https://github.com/\(githubUsername)/\(repoName)/blob/main/docs/privacy-policy.md")!
    }

    static var termsOfUseURL: URL {
        URL(string: "https://github.com/\(githubUsername)/\(repoName)/blob/main/docs/terms-of-use.md")!
    }

    static var supportURL: URL {
        URL(string: "https://github.com/\(githubUsername)/\(repoName)/issues")!
    }

    // MARK: - App Info
    static let appVersion = "1.0"
    static let supportEmail = "your-email@example.com" // TODO: Update this

    // MARK: - StoreKit Product IDs
    enum ProductIDs {
        static let monthlyPro = "com.ryankim.fencecalculator.pro.monthly.v2"
        static let lifetimePro = "com.ryankim.fencecalculator.pro.lifetime"
    }
}
