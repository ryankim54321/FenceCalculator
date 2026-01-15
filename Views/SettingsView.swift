import SwiftUI
import StoreKit

// MARK: - Settings View
struct SettingsView: View {
    @Binding var isPro: Bool
    @Environment(\.dismiss) private var dismiss
    @Environment(\.requestReview) private var requestReview

    @AppStorage("defaultUnit") private var defaultUnit = "feet"
    @AppStorage("hapticEnabled") private var hapticEnabled = true

    var body: some View {
        NavigationStack {
            List {
                // Pro Section
                if !isPro {
                    Section {
                        ProUpgradeRow(isPro: $isPro)
                    }
                }

                // Preferences
                Section("Preferences") {
                    // Default Unit
                    Picker("Default Unit", selection: $defaultUnit) {
                        Text("Feet").tag("feet")
                        Text("Meters").tag("meters")
                    }

                    // Haptic Feedback
                    Toggle(isOn: $hapticEnabled) {
                        Label("Haptic Feedback", systemImage: "hand.tap.fill")
                    }
                    .tint(Design.Colors.primary)
                }

                // Support
                Section("Support") {
                    // Rate App
                    Button(action: {
                        requestReview()
                    }) {
                        Label("Rate This App", systemImage: "star.fill")
                            .foregroundStyle(Design.Colors.textPrimary)
                    }

                    // Share App
                    ShareLink(
                        item: URL(string: "https://apps.apple.com/app/fence-calculator/id123456789")!,
                        subject: Text("Fence Calculator"),
                        message: Text("Check out this fence calculator app!")
                    ) {
                        Label("Share App", systemImage: "square.and.arrow.up")
                            .foregroundStyle(Design.Colors.textPrimary)
                    }

                    // Contact
                    Link(destination: URL(string: "mailto:support@fencecalculator.app")!) {
                        Label("Contact Support", systemImage: "envelope.fill")
                            .foregroundStyle(Design.Colors.textPrimary)
                    }
                }

                // Legal
                Section("Legal") {
                    Link(destination: AppConfig.privacyPolicyURL) {
                        Label("Privacy Policy", systemImage: "hand.raised.fill")
                            .foregroundStyle(Design.Colors.textPrimary)
                    }

                    Link(destination: AppConfig.termsOfUseURL) {
                        Label("Terms of Use", systemImage: "doc.text.fill")
                            .foregroundStyle(Design.Colors.textPrimary)
                    }
                }

                // Restore Purchase
                Section {
                    Button(action: restorePurchases) {
                        Label("Restore Purchases", systemImage: "arrow.clockwise")
                            .foregroundStyle(Design.Colors.primary)
                    }
                }

                // App Info
                Section {
                    HStack {
                        Text("Version")
                        Spacer()
                        Text(appVersion)
                            .foregroundStyle(Design.Colors.textSecondary)
                    }
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                    .foregroundStyle(Design.Colors.primary)
                }
            }
        }
    }

    private var appVersion: String {
        let version = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0"
        let build = Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "1"
        return "\(version) (\(build))"
    }

    private func restorePurchases() {
        Task {
            do {
                try await AppStore.sync()

                for await result in Transaction.currentEntitlements {
                    if case .verified(let transaction) = result {
                        if transaction.productID == "com.fencecalculator.pro" {
                            await MainActor.run {
                                isPro = true
                                HapticManager.shared.success()
                            }
                            return
                        }
                    }
                }
            } catch {
                print("Restore failed: \(error)")
            }
        }
    }
}

// MARK: - Pro Upgrade Row
struct ProUpgradeRow: View {
    @Binding var isPro: Bool
    @State private var showPaywall = false

    var body: some View {
        Button(action: {
            showPaywall = true
        }) {
            HStack(spacing: Design.Spacing.md) {
                Image(systemName: "star.fill")
                    .font(.system(size: 24))
                    .foregroundStyle(Design.Colors.primary)

                VStack(alignment: .leading, spacing: 2) {
                    Text("Upgrade to Pro")
                        .font(Design.Typography.headline)
                        .foregroundStyle(Design.Colors.textPrimary)

                    Text("Unlock all features")
                        .font(Design.Typography.caption)
                        .foregroundStyle(Design.Colors.textSecondary)
                }

                Spacer()

                Text("$2.99")
                    .font(Design.Typography.headline)
                    .foregroundStyle(Design.Colors.primary)
            }
            .padding(.vertical, Design.Spacing.xs)
        }
        .sheet(isPresented: $showPaywall) {
            PaywallView(isPro: $isPro)
        }
    }
}

// MARK: - Preview
#Preview {
    SettingsView(isPro: .constant(false))
}
