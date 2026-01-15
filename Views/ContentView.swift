import SwiftUI
import SwiftData

struct ContentView: View {
    @State private var showPaywall = false
    @State private var showSettings = false
    @AppStorage("isPro") private var isPro = false

    var body: some View {
        NavigationStack {
            CalculatorView(isPro: isPro, onUnlockPro: {
                showPaywall = true
            })
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button(action: { showSettings = true }) {
                        Image(systemName: "gearshape.fill")
                            .foregroundStyle(Design.Colors.textSecondary)
                    }
                }
            }
        }
        .sheet(isPresented: $showPaywall) {
            PaywallView(isPro: $isPro)
        }
        .sheet(isPresented: $showSettings) {
            SettingsView(isPro: $isPro)
        }
    }
}

// MARK: - Calculator View
struct CalculatorView: View {
    let isPro: Bool
    let onUnlockPro: () -> Void

    // Input values
    @State private var fenceLength: Double = 100
    @State private var fenceHeight: Double = 6
    @State private var postSpacing: Double = 8
    @State private var picketWidth: Double = 3.5
    @State private var picketGap: Double = 0.5

    // Cost inputs (Pro)
    @State private var postCost: Double = 12.99
    @State private var railCost: Double = 5.99
    @State private var picketCost: Double = 2.49

    // UI State
    @State private var showAllInputs = false
    @State private var resultOpacity: Double = 1

    var calculation: FenceCalculation {
        FenceCalculation.calculate(
            fenceLength: fenceLength,
            fenceHeight: fenceHeight,
            postSpacing: postSpacing,
            picketWidth: picketWidth,
            picketGap: picketGap,
            postCost: isPro ? postCost : nil,
            railCost: isPro ? railCost : nil,
            picketCost: isPro ? picketCost : nil
        )
    }

    var body: some View {
        ScrollView {
            VStack(spacing: Design.Spacing.lg) {
                // Header
                headerView

                // Main Inputs
                mainInputsSection

                // Advanced Inputs (Collapsible)
                advancedInputsSection

                // Results
                ResultCard(
                    calculation: calculation,
                    isPro: isPro,
                    onUnlockPro: onUnlockPro
                )
                .opacity(resultOpacity)
                .onChange(of: fenceLength) { animateResult() }
                .onChange(of: fenceHeight) { animateResult() }
                .onChange(of: postSpacing) { animateResult() }

                // Fence Visualization (Pro)
                if isPro {
                    FenceVisualization(
                        fenceLength: fenceLength,
                        fenceHeight: fenceHeight,
                        postSpacing: postSpacing,
                        picketWidth: picketWidth,
                        picketGap: picketGap
                    )
                }

                // Pro Cost Inputs
                if isPro {
                    costInputsSection
                }

                Spacer(minLength: Design.Spacing.xxl)
            }
            .padding(.horizontal, Design.Spacing.md)
        }
        .background(Design.Colors.backgroundLight.ignoresSafeArea())
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                if isPro {
                    proBadge
                }
            }
        }
    }

    // MARK: - Header
    private var headerView: some View {
        VStack(spacing: Design.Spacing.xs) {
            Image(systemName: "fence")
                .font(.system(size: 48))
                .foregroundStyle(Design.Colors.primary)
                .symbolEffect(.pulse, options: .repeating.speed(0.5))

            Text("Fence Calculator")
                .font(Design.Typography.largeTitle)
                .foregroundStyle(Design.Colors.textPrimary)

            Text("Calculate exactly what you need")
                .font(Design.Typography.callout)
                .foregroundStyle(Design.Colors.textSecondary)
        }
        .padding(.top, Design.Spacing.lg)
        .padding(.bottom, Design.Spacing.md)
    }

    // MARK: - Main Inputs
    private var mainInputsSection: some View {
        VStack(spacing: Design.Spacing.md) {
            InputCard(config: .fenceLength, value: $fenceLength)
            InputCard(config: .fenceHeight, value: $fenceHeight)
        }
    }

    // MARK: - Advanced Inputs
    private var advancedInputsSection: some View {
        VStack(spacing: Design.Spacing.md) {
            // Toggle Button
            Button(action: {
                withAnimation(Design.Animation.smooth) {
                    showAllInputs.toggle()
                }
                HapticManager.shared.impact(.light)
            }) {
                HStack {
                    Text("Advanced Options")
                        .font(Design.Typography.headline)
                        .foregroundStyle(Design.Colors.textSecondary)

                    Spacer()

                    Image(systemName: "chevron.down")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(Design.Colors.textSecondary)
                        .rotationEffect(.degrees(showAllInputs ? 180 : 0))
                }
                .padding(Design.Spacing.md)
                .background(Design.Colors.cardLight.opacity(0.5))
                .clipShape(RoundedRectangle(cornerRadius: Design.Radius.md))
            }
            .buttonStyle(.plain)

            // Collapsible Content
            if showAllInputs {
                VStack(spacing: Design.Spacing.md) {
                    InputCard(config: .postSpacing, value: $postSpacing)
                    InputCard(config: .picketWidth, value: $picketWidth)
                    InputCard(config: .picketGap, value: $picketGap)
                }
                .transition(.asymmetric(
                    insertion: .opacity.combined(with: .move(edge: .top)),
                    removal: .opacity
                ))
            }
        }
    }

    // MARK: - Cost Inputs (Pro)
    private var costInputsSection: some View {
        VStack(spacing: Design.Spacing.md) {
            HStack {
                Image(systemName: "dollarsign.circle.fill")
                    .foregroundStyle(Design.Colors.success)

                Text("Material Costs")
                    .font(Design.Typography.headline)
                    .foregroundStyle(Design.Colors.textPrimary)

                Spacer()
            }
            .padding(.top, Design.Spacing.md)

            VStack(spacing: Design.Spacing.sm) {
                CostInputRow(label: "Post (4×4×8')", value: $postCost)
                CostInputRow(label: "Rail (2×4×8')", value: $railCost)
                CostInputRow(label: "Picket (1×4)", value: $picketCost)
            }
            .inputCardStyle()
        }
    }

    // MARK: - Pro Badge
    private var proBadge: some View {
        Text("PRO")
            .font(Design.Typography.caption)
            .fontWeight(.bold)
            .foregroundStyle(.white)
            .padding(.horizontal, Design.Spacing.sm)
            .padding(.vertical, Design.Spacing.xs)
            .background(
                Capsule()
                    .fill(Design.Colors.proBadge)
            )
    }

    // MARK: - Helpers
    private func animateResult() {
        withAnimation(Design.Animation.quick) {
            resultOpacity = 0.5
        }
        withAnimation(Design.Animation.quick.delay(0.1)) {
            resultOpacity = 1
        }
    }
}

// MARK: - Cost Input Row
struct CostInputRow: View {
    let label: String
    @Binding var value: Double

    var body: some View {
        HStack {
            Text(label)
                .font(Design.Typography.body)
                .foregroundStyle(Design.Colors.textSecondary)

            Spacer()

            HStack(spacing: 2) {
                Text("$")
                    .font(Design.Typography.body)
                    .foregroundStyle(Design.Colors.textSecondary)

                TextField("0.00", value: $value, format: .number.precision(.fractionLength(2)))
                    .font(Design.Typography.body)
                    .foregroundStyle(Design.Colors.textPrimary)
                    .keyboardType(.decimalPad)
                    .multilineTextAlignment(.trailing)
                    .frame(width: 70)
            }
        }
        .padding(.vertical, Design.Spacing.xs)
    }
}

// MARK: - Preview
#Preview {
    ContentView()
}
