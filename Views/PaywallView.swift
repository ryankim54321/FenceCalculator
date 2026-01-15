import SwiftUI
import StoreKit

// MARK: - Paywall View
struct PaywallView: View {
    @Binding var isPro: Bool
    @Environment(\.dismiss) private var dismiss
    @State private var isLoading = false
    @State private var selectedProduct: Product?
    @State private var products: [Product] = []
    @State private var selectedPlanIndex = 1 // Default to lifetime (best value)

    // Product IDs
    private let monthlyId = AppConfig.ProductIDs.monthlyPro
    private let lifetimeId = AppConfig.ProductIDs.lifetimePro

    private var monthlyProduct: Product? {
        products.first { $0.id == monthlyId }
    }

    private var lifetimeProduct: Product? {
        products.first { $0.id == lifetimeId }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: Design.Spacing.xl) {
                    // Header
                    headerSection

                    // Features
                    featuresSection

                    // Pricing Options
                    pricingSection

                    // Purchase Button
                    purchaseButton

                    // Restore
                    restoreButton

                    // Terms
                    termsSection
                }
                .padding(Design.Spacing.lg)
            }
            .background(Design.Colors.backgroundLight.ignoresSafeArea())
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark.circle.fill")
                            .font(.system(size: 24))
                            .foregroundStyle(Design.Colors.textSecondary)
                    }
                }
            }
        }
        .task {
            await loadProducts()
        }
    }

    // MARK: - Header
    private var headerSection: some View {
        VStack(spacing: Design.Spacing.md) {
            // Pro Badge
            HStack(spacing: Design.Spacing.xs) {
                Image(systemName: "star.fill")
                Text("PRO")
                Image(systemName: "star.fill")
            }
            .font(.system(size: 14, weight: .bold))
            .foregroundStyle(.white)
            .padding(.horizontal, Design.Spacing.lg)
            .padding(.vertical, Design.Spacing.sm)
            .background(
                Capsule()
                    .fill(Design.Colors.proBadge)
            )

            Text("Unlock Full Power")
                .font(Design.Typography.largeTitle)
                .foregroundStyle(Design.Colors.textPrimary)

            Text("Cost estimates, fence visualization, and unlimited projects")
                .font(Design.Typography.body)
                .foregroundStyle(Design.Colors.textSecondary)
                .multilineTextAlignment(.center)
        }
        .padding(.top, Design.Spacing.lg)
    }

    // MARK: - Features
    private var featuresSection: some View {
        VStack(spacing: Design.Spacing.md) {
            FeatureRow(
                icon: "dollarsign.circle.fill",
                title: "Cost Estimation",
                description: "Enter material prices for accurate budget planning"
            )

            FeatureRow(
                icon: "ruler.fill",
                title: "Fence Visualization",
                description: "See your fence layout with scaled diagram"
            )

            FeatureRow(
                icon: "folder.fill",
                title: "Save Projects",
                description: "Store unlimited fence calculations"
            )

            FeatureRow(
                icon: "square.and.arrow.up.fill",
                title: "Export & Share",
                description: "Share material lists as PDF"
            )
        }
        .padding(Design.Spacing.lg)
        .background(Design.Colors.cardLight)
        .clipShape(RoundedRectangle(cornerRadius: Design.Radius.xl))
        .shadow(
            color: Design.Shadows.md.color,
            radius: Design.Shadows.md.radius,
            x: Design.Shadows.md.x,
            y: Design.Shadows.md.y
        )
    }

    // MARK: - Pricing
    private var pricingSection: some View {
        VStack(spacing: Design.Spacing.md) {
            // Monthly Option
            PricingOption(
                title: "Monthly",
                price: monthlyProduct?.displayPrice ?? "$1.99",
                subtitle: "per month",
                isSelected: selectedPlanIndex == 0,
                badge: nil
            )
            .onTapGesture {
                HapticManager.shared.light()
                selectedPlanIndex = 0
            }

            // Lifetime Option
            PricingOption(
                title: "Lifetime",
                price: lifetimeProduct?.displayPrice ?? "$4.99",
                subtitle: "one-time purchase",
                isSelected: selectedPlanIndex == 1,
                badge: "BEST VALUE"
            )
            .onTapGesture {
                HapticManager.shared.light()
                selectedPlanIndex = 1
            }
        }
    }

    // MARK: - Purchase Button
    private var purchaseButton: some View {
        Button(action: purchase) {
            HStack {
                if isLoading {
                    ProgressView()
                        .tint(.white)
                } else {
                    Text(selectedPlanIndex == 0 ? "Start Monthly" : "Get Lifetime Access")
                        .font(Design.Typography.headline)
                }
            }
            .frame(maxWidth: .infinity)
            .padding(Design.Spacing.md)
            .background(
                RoundedRectangle(cornerRadius: Design.Radius.md)
                    .fill(Design.Colors.proBadge)
            )
            .foregroundStyle(.white)
        }
        .disabled(isLoading)
        .buttonStyle(.plain)
    }

    // MARK: - Restore Button
    private var restoreButton: some View {
        Button(action: restore) {
            Text("Restore Purchase")
                .font(Design.Typography.callout)
                .foregroundStyle(Design.Colors.primary)
        }
    }

    // MARK: - Terms
    private var termsSection: some View {
        VStack(spacing: Design.Spacing.sm) {
            if selectedPlanIndex == 0 {
                Text("Cancel anytime. Subscription auto-renews monthly.")
                    .font(Design.Typography.caption)
                    .foregroundStyle(Design.Colors.textSecondary)
                    .multilineTextAlignment(.center)
            }

            HStack(spacing: Design.Spacing.md) {
                Link("Terms of Use", destination: AppConfig.termsOfUseURL)
                Text("•")
                Link("Privacy Policy", destination: AppConfig.privacyPolicyURL)
            }
            .font(Design.Typography.caption)
            .foregroundStyle(Design.Colors.textSecondary)
        }
    }

    // MARK: - StoreKit Methods
    private func loadProducts() async {
        do {
            products = try await Product.products(for: [monthlyId, lifetimeId])
        } catch {
            print("Failed to load products: \(error)")
        }
    }

    private func purchase() {
        let productToPurchase = selectedPlanIndex == 0 ? monthlyProduct : lifetimeProduct

        guard let product = productToPurchase else {
            // For testing without actual product
            withAnimation {
                isPro = true
            }
            HapticManager.shared.success()
            dismiss()
            return
        }

        isLoading = true

        Task {
            do {
                let result = try await product.purchase()

                switch result {
                case .success(let verification):
                    switch verification {
                    case .verified(_):
                        await MainActor.run {
                            isPro = true
                            isLoading = false
                            HapticManager.shared.success()
                            dismiss()
                        }
                    case .unverified(_, _):
                        await MainActor.run {
                            isLoading = false
                        }
                    }
                case .userCancelled:
                    await MainActor.run {
                        isLoading = false
                    }
                case .pending:
                    await MainActor.run {
                        isLoading = false
                    }
                @unknown default:
                    await MainActor.run {
                        isLoading = false
                    }
                }
            } catch {
                await MainActor.run {
                    isLoading = false
                }
                print("Purchase failed: \(error)")
            }
        }
    }

    private func restore() {
        Task {
            do {
                try await AppStore.sync()

                for await result in Transaction.currentEntitlements {
                    if case .verified(let transaction) = result {
                        if transaction.productID == monthlyId || transaction.productID == lifetimeId {
                            await MainActor.run {
                                isPro = true
                                HapticManager.shared.success()
                                dismiss()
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

// MARK: - Pricing Option
struct PricingOption: View {
    let title: String
    let price: String
    let subtitle: String
    let isSelected: Bool
    let badge: String?

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                if let badge = badge {
                    Text(badge)
                        .font(.system(size: 10, weight: .bold))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 2)
                        .background(
                            Capsule()
                                .fill(Design.Colors.success)
                        )
                }

                Text(title)
                    .font(Design.Typography.headline)
                    .foregroundStyle(Design.Colors.textPrimary)

                Text(subtitle)
                    .font(Design.Typography.caption)
                    .foregroundStyle(Design.Colors.textSecondary)
            }

            Spacer()

            Text(price)
                .font(Design.Typography.title)
                .foregroundStyle(Design.Colors.textPrimary)

            // Selection indicator
            Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                .font(.system(size: 24))
                .foregroundStyle(isSelected ? Design.Colors.primary : Design.Colors.textSecondary.opacity(0.3))
        }
        .padding(Design.Spacing.md)
        .background(
            RoundedRectangle(cornerRadius: Design.Radius.md)
                .fill(Design.Colors.cardLight)
                .overlay(
                    RoundedRectangle(cornerRadius: Design.Radius.md)
                        .stroke(isSelected ? Design.Colors.primary : Color.clear, lineWidth: 2)
                )
        )
    }
}

// MARK: - Feature Row
struct FeatureRow: View {
    let icon: String
    let title: String
    let description: String

    var body: some View {
        HStack(spacing: Design.Spacing.md) {
            Image(systemName: icon)
                .font(.system(size: 24))
                .foregroundStyle(Design.Colors.primary)
                .frame(width: 40)

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(Design.Typography.headline)
                    .foregroundStyle(Design.Colors.textPrimary)

                Text(description)
                    .font(Design.Typography.caption)
                    .foregroundStyle(Design.Colors.textSecondary)
            }

            Spacer()
        }
    }
}

// MARK: - Preview
#Preview {
    PaywallView(isPro: .constant(false))
}
