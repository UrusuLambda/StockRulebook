//
//  PremiumPurchaseView.swift
//  StockRulebook
//
//  Created by ThothChildren on 2025/10/26.
//

import SwiftUI
import RevenueCat

struct PremiumPurchaseView: View {
    @Environment(\.dismiss) var dismiss
    @StateObject private var revenueCatManager = RevenueCatManager.shared
    @State private var selectedPackage: Package?
    @State private var isPurchasing = false
    @State private var errorMessage: String?
    @State private var showError = false

    var monthlyPackage: Package? {
        revenueCatManager.offerings?.current?.monthly
    }

    var body: some View {
        ZStack {
            // Background gradient - Luxury black
            LinearGradient(
                colors: [
                    Color(red: 0.05, green: 0.05, blue: 0.05),
                    Color(red: 0.12, green: 0.12, blue: 0.12),
                    Color(red: 0.08, green: 0.08, blue: 0.08)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 0) {
                    // Close button
                    HStack {
                        Spacer()
                        Button(action: { dismiss() }) {
                            Image(systemName: "xmark")
                                .font(.system(size: 16, weight: .medium))
                                .foregroundColor(.white.opacity(0.6))
                                .frame(width: 44, height: 44)
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 16)

                    VStack(spacing: 40) {
                        // Premium Badge
                        VStack(spacing: 24) {
                            ZStack {
                                Circle()
                                    .fill(
                                        LinearGradient(
                                            colors: [
                                                Color.white.opacity(0.15),
                                                Color.white.opacity(0.05)
                                            ],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .frame(width: 100, height: 100)
                                    .overlay(
                                        Circle()
                                            .stroke(
                                                LinearGradient(
                                                    colors: [
                                                        Color.white.opacity(0.3),
                                                        Color.white.opacity(0.1)
                                                    ],
                                                    startPoint: .topLeading,
                                                    endPoint: .bottomTrailing
                                                ),
                                                lineWidth: 1
                                            )
                                    )

                                Image(systemName: "crown.fill")
                                    .font(.system(size: 44, weight: .medium))
                                    .foregroundStyle(
                                        LinearGradient(
                                            colors: [
                                                Color.white,
                                                Color.white.opacity(0.7)
                                            ],
                                            startPoint: .top,
                                            endPoint: .bottom
                                        )
                                    )
                            }

                            VStack(spacing: 12) {
                                Text(NSLocalizedString("PREMIUM", comment: ""))
                                    .font(.system(size: 14, weight: .bold))
                                    .tracking(4)
                                    .foregroundColor(.white.opacity(0.5))

                                Text(NSLocalizedString("StockRulebook", comment: ""))
                                    .font(.system(size: 28, weight: .bold))
                                    .tracking(1)
                                    .foregroundStyle(
                                        LinearGradient(
                                            colors: [
                                                Color.white,
                                                Color.white.opacity(0.8)
                                            ],
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        )
                                    )

                                Text(revenueCatManager.isPremium ?
                                     NSLocalizedString("プレミアムプランをご利用中", comment: "") :
                                     NSLocalizedString("プレミアムで全機能を解放", comment: ""))
                                    .font(.system(size: 15, weight: .regular))
                                    .foregroundColor(.white.opacity(0.6))
                                    .tracking(0.5)
                            }
                        }
                        .padding(.top, 40)

                        // Premium Status Badge (if subscribed)
                        if revenueCatManager.isPremium {
                            HStack(spacing: 12) {
                                Image(systemName: "checkmark.seal.fill")
                                    .font(.system(size: 20))
                                    .foregroundColor(.green)

                                VStack(alignment: .leading, spacing: 4) {
                                    Text(NSLocalizedString("プレミアム会員", comment: ""))
                                        .font(.system(size: 16, weight: .bold))
                                        .foregroundColor(.white)

                                    Text(NSLocalizedString("月額サブスクリプション", comment: ""))
                                        .font(.system(size: 13, weight: .regular))
                                        .foregroundColor(.white.opacity(0.6))
                                }

                                Spacer()
                            }
                            .padding(20)
                            .background(
                                RoundedRectangle(cornerRadius: 16)
                                    .fill(Color.green.opacity(0.15))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 16)
                                            .stroke(Color.green.opacity(0.3), lineWidth: 1)
                                    )
                            )
                            .padding(.horizontal, 24)
                        }

                        // Features
                        VStack(spacing: 16) {
                            PremiumFeatureRow(
                                icon: "eye.slash.fill",
                                title: NSLocalizedString("広告なし", comment: ""),
                                description: NSLocalizedString("すべての広告を削除して快適に", comment: "")
                            )
                        }
                        .padding(.horizontal, 24)

                        // Subscription Plan
                        if let package = monthlyPackage {
                            VStack(spacing: 16) {
                                PremiumPackageCard(package: package)
                            }
                            .padding(.horizontal, 24)
                            .padding(.top, 24)

                            // Subscribe Button
                            Button(action: {
                                if !revenueCatManager.isPremium {
                                    purchasePackage(package)
                                }
                            }) {
                                VStack(spacing: 8) {
                                    if isPurchasing {
                                        ProgressView()
                                            .tint(.black)
                                    } else if revenueCatManager.isPremium {
                                        HStack(spacing: 8) {
                                            Image(systemName: "checkmark.circle.fill")
                                                .font(.system(size: 18))
                                            Text(NSLocalizedString("利用中", comment: ""))
                                                .font(.system(size: 18, weight: .bold))
                                                .tracking(0.5)
                                        }
                                    } else {
                                        Text(NSLocalizedString("プレミアムを始める", comment: ""))
                                            .font(.system(size: 18, weight: .bold))
                                            .tracking(0.5)

                                        Text(package.localizedPriceString + NSLocalizedString("/月", comment: ""))
                                            .font(.system(size: 13, weight: .medium))
                                            .opacity(0.8)
                                    }
                                }
                                .foregroundColor(.black)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 20)
                                .background(
                                    LinearGradient(
                                        colors: [
                                            Color.white,
                                            Color.white.opacity(0.95)
                                        ],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .cornerRadius(16)
                                .shadow(color: Color.white.opacity(0.2), radius: 20, x: 0, y: 10)
                            }
                            .disabled(isPurchasing || revenueCatManager.isPremium)
                            .padding(.horizontal, 24)
                            .padding(.top, 16)

                            // Restore Button
                            Button(action: {
                                restorePurchases()
                            }) {
                                Text(NSLocalizedString("購入を復元", comment: ""))
                                    .font(.system(size: 14, weight: .medium))
                                    .foregroundColor(.white.opacity(0.6))
                                    .underline()
                            }
                            .padding(.top, 12)
                        } else {
                            ProgressView()
                                .tint(.white)
                                .padding(.top, 40)
                        }

                        // Terms
                        VStack(spacing: 8) {
                            Text(NSLocalizedString("自動更新されます。いつでもキャンセル可能です。", comment: ""))
                                .font(.system(size: 11, weight: .regular))
                                .foregroundColor(.white.opacity(0.4))
                                .tracking(0.3)

                            HStack(spacing: 16) {
                                Button(action: {
                                    // TODO: Show terms
                                }) {
                                    Text(NSLocalizedString("利用規約", comment: ""))
                                        .font(.system(size: 11, weight: .medium))
                                        .foregroundColor(.white.opacity(0.5))
                                        .underline()
                                }

                                Button(action: {
                                    // TODO: Show privacy
                                }) {
                                    Text(NSLocalizedString("プライバシーポリシー", comment: ""))
                                        .font(.system(size: 11, weight: .medium))
                                        .foregroundColor(.white.opacity(0.5))
                                        .underline()
                                }
                            }
                        }
                        .padding(.top, 8)
                        .padding(.bottom, 40)
                    }
                }
            }
        }
        .alert(NSLocalizedString("エラー", comment: ""), isPresented: $showError) {
            Button(NSLocalizedString("OK", comment: ""), role: .cancel) {}
        } message: {
            Text(errorMessage ?? "")
        }
    }

    private func purchasePackage(_ package: Package) {
        isPurchasing = true
        revenueCatManager.purchase(package: package) { success, error in
            isPurchasing = false
            if success {
                dismiss()
            } else if let error = error {
                errorMessage = error.localizedDescription
                showError = true
            }
        }
    }

    private func restorePurchases() {
        isPurchasing = true
        revenueCatManager.restorePurchases { success, error in
            isPurchasing = false
            if success {
                if revenueCatManager.isPremium {
                    dismiss()
                } else {
                    errorMessage = NSLocalizedString("復元する購入が見つかりませんでした", comment: "")
                    showError = true
                }
            } else if let error = error {
                errorMessage = error.localizedDescription
                showError = true
            }
        }
    }
}

struct PremiumFeatureRow: View {
    let icon: String
    let title: String
    let description: String

    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(Color.white.opacity(0.08))
                    .frame(width: 48, height: 48)

                Image(systemName: icon)
                    .font(.system(size: 20, weight: .medium))
                    .foregroundColor(.white.opacity(0.9))
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)
                    .tracking(0.3)

                Text(description)
                    .font(.system(size: 13, weight: .regular))
                    .foregroundColor(.white.opacity(0.5))
                    .tracking(0.2)
            }

            Spacer()
        }
    }
}

struct PremiumPackageCard: View {
    let package: Package

    var body: some View {
        VStack(spacing: 0) {
            HStack(alignment: .center, spacing: 16) {
                VStack(alignment: .leading, spacing: 6) {
                    Text(NSLocalizedString("月額プラン", comment: ""))
                        .font(.system(size: 17, weight: .bold))
                        .foregroundColor(.white)
                        .tracking(0.3)

                    Text(NSLocalizedString("毎月自動更新", comment: ""))
                        .font(.system(size: 13, weight: .regular))
                        .foregroundColor(.white.opacity(0.6))
                        .tracking(0.2)
                }

                Spacer()

                VStack(alignment: .trailing, spacing: 2) {
                    Text(package.localizedPriceString)
                        .font(.system(size: 24, weight: .bold))
                        .foregroundColor(.white)
                        .tracking(0.5)

                    Text(NSLocalizedString("/月", comment: ""))
                        .font(.system(size: 13, weight: .medium))
                        .foregroundColor(.white.opacity(0.5))
                }
            }
            .padding(24)
        }
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(
                    LinearGradient(
                        colors: [
                            Color.white.opacity(0.15),
                            Color.white.opacity(0.08)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(
                            LinearGradient(
                                colors: [
                                    Color.white.opacity(0.4),
                                    Color.white.opacity(0.2)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 2
                        )
                )
        )
    }
}
