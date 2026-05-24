//
//  TinyWinsPaywallView.swift
//  TinyWins
//
//  Created by Eva Sira Madarasz
//

import SwiftUI
import RevenueCat


struct TinyWinsPaywallView: View {
    @Environment(\.dismiss) private var dismiss

    let entitlementID = "tinywins_pro" // change to your RevenueCat entitlement ID

    @State private var package: Package?
    @State private var priceText = "$5.99"
    @State private var isLoading = false
    @State private var errorMessage: String?

    let onUnlocked: () -> Void

    private let eulaURL = URL(string: "https://www.apple.com/legal/internet-services/itunes/dev/stdeula/")!
    private let privacyURL = URL(string: "https://YOUR-PRIVACY-URL.com")!
    private let termsURL = URL(string: "https://YOUR-TERMS-URL.com")!

    var body: some View {
        ZStack {
            TinyWinsTheme.background.ignoresSafeArea()

            VStack(spacing: 24) {
                HStack {
                    Spacer()
                    Button { dismiss() } label: {
                        Image(systemName: "xmark")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundStyle(.white.opacity(0.75))
                            .padding(10)
                            .background(.white.opacity(0.12))
                            .clipShape(Circle())
                    }
                }

                Spacer()

                VStack(spacing: 18) {
                    Image(systemName: "star.circle.fill")
                        .font(.system(size: 44, weight: .semibold))
                        .foregroundStyle(TinyWinsTheme.firefly)
                        .shadow(color: TinyWinsTheme.firefly.opacity(0.7), radius: 18)

                    Text("Unlock TinyWins")
                        .font(.system(size: 34, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)

                    Text("Keep every little victory glowing. Track your wins, build momentum, and watch your jar fill with proof that you’re moving forward.")
                        .font(.system(size: 17, weight: .medium, design: .rounded))
                        .foregroundStyle(.white.opacity(0.78))
                        .multilineTextAlignment(.center)
                        .lineSpacing(4)
                }

                VStack(spacing: 14) {
                    PaywallBenefitRow(icon: "checkmark.seal.fill", text: "Unlimited TinyWins")
                    PaywallBenefitRow(icon: "sparkle.magnifyingglass", text: "Full progress history")
                    PaywallBenefitRow(icon: "flame.fill", text: "Build your daily momentum")
                    PaywallBenefitRow(icon: "lock.open.fill", text: "One-time payment. No subscription.")
                }
                .padding(22)
                .background(.white.opacity(0.10))
                .clipShape(RoundedRectangle(cornerRadius: 28))
                .overlay {
                    RoundedRectangle(cornerRadius: 28)
                        .stroke(.white.opacity(0.14), lineWidth: 1)
                }

                if let errorMessage {
                    Text(errorMessage)
                        .font(.caption)
                        .foregroundStyle(.red.opacity(0.9))
                        .multilineTextAlignment(.center)
                }

                Button {
                    purchase()
                } label: {
                    VStack(spacing: 3) {
                        if isLoading {
                            ProgressView()
                                .tint(.white)
                        } else {
                            Text("Unlock Forever")
                                .font(.system(size: 18, weight: .bold, design: .rounded))

                            Text("One-time payment • \(priceText)")
                                .font(.system(size: 13, weight: .semibold, design: .rounded))
                                .opacity(0.85)
                        }
                    }
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 17)
                    .background(
                        LinearGradient(
                            colors: [TinyWinsTheme.firefly, TinyWinsTheme.firefly.opacity(0.72)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 22))
                    .shadow(color: TinyWinsTheme.firefly.opacity(0.35), radius: 18, y: 8)
                }
                .disabled(isLoading || package == nil)

                Button {
                    restore()
                } label: {
                    Text("Restore Purchase")
                        .font(.system(size: 14, weight: .semibold, design: .rounded))
                        .foregroundStyle(.white.opacity(0.75))
                }
                .disabled(isLoading)

                legalLinks.padding(.top, 4)

                Spacer()
            }
            .padding(24)
        }
        .task {
            await loadOffering()
        }
    }

    private var legalLinks: some View {
        HStack(spacing: 10) {
            Link("EULA", destination: eulaURL)
            Text("•")
            Link("Privacy", destination: privacyURL)
            Text("•")
            Link("Terms", destination: termsURL)
        }
        .font(.system(size: 12, weight: .medium, design: .rounded))
        .foregroundStyle(.white.opacity(0.62))
    }

    private func loadOffering() async {
        do {
            let offerings = try await Purchases.shared.offerings()
            if let currentPackage = offerings.current?.availablePackages.first {
                package = currentPackage
                priceText = currentPackage.storeProduct.localizedPriceString
            } else {
                errorMessage = "Purchase unavailable right now. Please try again later."
            }
        } catch {
            errorMessage = "Couldn’t load purchase options."
        }
    }

    private func purchase() {
        guard let package else { return }

        isLoading = true
        errorMessage = nil

        Purchases.shared.purchase(package: package) { _, customerInfo, error, userCancelled in
            isLoading = false

            if userCancelled { return }

            if let error {
                errorMessage = error.localizedDescription
                return
            }

            if customerInfo?.entitlements.active[entitlementID] != nil {
                onUnlocked()
                dismiss()
            }
        }
    }

    private func restore() {
        isLoading = true
        errorMessage = nil

        Purchases.shared.restorePurchases { customerInfo, error in
            isLoading = false

            if let error {
                errorMessage = error.localizedDescription
                return
            }

            if customerInfo?.entitlements.active[entitlementID] != nil {
                onUnlocked()
                dismiss()
            } else {
                errorMessage = "No previous purchase found."
            }
        }
    }
}

#Preview {
    TinyWinsPaywallView(
        onUnlocked: {
            print("Unlocked")
        }
    )
}

private struct PaywallBenefitRow: View {
    let icon: String
    let text: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 16, weight: .bold))
                .foregroundStyle(TinyWinsTheme.firefly)
                .frame(width: 24)

            Text(text)
                .font(.system(size: 16, weight: .semibold, design: .rounded))
                .foregroundStyle(.white.opacity(0.88))

            Spacer()
        }
    }
}
