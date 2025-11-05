//
//  SettingsView.swift
//  StockRulebook
//
//  Created by ThothChildren on 2025/10/25.
//

import SwiftUI
import UserNotifications

struct SettingsView: View {
    @StateObject private var userSettingsRepository = UserSettingsRepository()
    @StateObject private var revenueCatManager = RevenueCatManager.shared
    @State private var showPremiumPurchase = false
    @State private var showNotificationSettings = false

    var body: some View {
        ScrollView {
            VStack(spacing: 28) {
                // Premium Card
                Button(action: {
                    showPremiumPurchase = true
                }) {
                    HStack(spacing: 16) {
                        ZStack {
                            Circle()
                                .fill(
                                    LinearGradient(
                                        colors: revenueCatManager.isPremium ? [
                                            Color.green.opacity(0.8),
                                            Color.green
                                        ] : [
                                            Color(red: 0.1, green: 0.1, blue: 0.1),
                                            Color(red: 0.2, green: 0.2, blue: 0.2)
                                        ],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .frame(width: 56, height: 56)

                            Image(systemName: revenueCatManager.isPremium ? "checkmark.seal.fill" : "crown.fill")
                                .font(.system(size: 24, weight: .medium))
                                .foregroundColor(.white)
                        }

                        VStack(alignment: .leading, spacing: 4) {
                            HStack(spacing: 8) {
                                Text(NSLocalizedString("プレミアム版", comment: ""))
                                    .font(.system(size: 18, weight: .bold))
                                    .foregroundColor(.black)
                                    .tracking(0.5)

                                if revenueCatManager.isPremium {
                                    Text(NSLocalizedString("利用中", comment: ""))
                                        .font(.system(size: 12, weight: .bold))
                                        .foregroundColor(.white)
                                        .padding(.horizontal, 8)
                                        .padding(.vertical, 4)
                                        .background(Color.green)
                                        .cornerRadius(6)
                                }
                            }

                            Text(revenueCatManager.isPremium ?
                                 NSLocalizedString("月額サブスクリプション", comment: "") :
                                 NSLocalizedString("全機能を解放", comment: ""))
                                .font(.system(size: 14, weight: .regular))
                                .foregroundColor(.gray.opacity(0.6))
                        }

                        Spacer()

                        Image(systemName: "chevron.right")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(.gray.opacity(0.4))
                    }
                    .padding(20)
                    .background(
                        LinearGradient(
                            colors: revenueCatManager.isPremium ? [
                                Color.green.opacity(0.05),
                                Color.green.opacity(0.08)
                            ] : [
                                Color(red: 0.95, green: 0.95, blue: 0.95),
                                Color(red: 0.98, green: 0.98, blue: 0.98)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .cornerRadius(16)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(revenueCatManager.isPremium ?
                                   Color.green.opacity(0.3) :
                                   Color.black.opacity(0.08),
                                   lineWidth: 1)
                    )
                    .shadow(color: Color.black.opacity(0.04), radius: 8, x: 0, y: 4)
                }
                .buttonStyle(PlainButtonStyle())

                // Notifications
                VStack(alignment: .leading, spacing: 16) {
                    Text(NSLocalizedString("通知設定", comment: ""))
                        .font(.system(size: 15, weight: .medium))
                        .foregroundColor(.gray.opacity(0.7))

                    Button(action: {
                        showNotificationSettings = true
                    }) {
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(NSLocalizedString("リマインダー", comment: ""))
                                    .font(.system(size: 16, weight: .medium))
                                    .foregroundColor(.black)

                                Text(NSLocalizedString("時間・頻度・内容をカスタマイズ", comment: ""))
                                    .font(.system(size: 13, weight: .regular))
                                    .foregroundColor(.gray.opacity(0.6))
                            }

                            Spacer()

                            Image(systemName: "chevron.right")
                                .font(.system(size: 14))
                                .foregroundColor(.gray.opacity(0.4))
                        }
                        .padding()
                        .background(Color.gray.opacity(0.04))
                        .cornerRadius(10)
                    }
                    .buttonStyle(PlainButtonStyle())
                }

                // Legal
                VStack(alignment: .leading, spacing: 16) {
                    Text(NSLocalizedString("法的情報", comment: ""))
                        .font(.system(size: 15, weight: .medium))
                        .foregroundColor(.gray.opacity(0.7))

                    VStack(spacing: 0) {
                        Button(action: {
                            if let url = URL(string: "https://stockrulebook.github.io") {
                                UIApplication.shared.open(url)
                            }
                        }) {
                            HStack {
                                Text(NSLocalizedString("プライバシーポリシー", comment: ""))
                                    .font(.system(size: 16))
                                    .foregroundColor(.black)

                                Spacer()

                                Image(systemName: "arrow.up.right")
                                    .font(.system(size: 14))
                                    .foregroundColor(.gray.opacity(0.4))
                            }
                            .padding()
                        }

                        Divider()
                            .padding(.leading, 16)

                        Button(action: {
                            if let url = URL(string: "https://www.apple.com/legal/internet-services/itunes/dev/stdeula/") {
                                UIApplication.shared.open(url)
                            }
                        }) {
                            HStack {
                                Text(NSLocalizedString("利用規約", comment: ""))
                                    .font(.system(size: 16))
                                    .foregroundColor(.black)

                                Spacer()

                                Image(systemName: "arrow.up.right")
                                    .font(.system(size: 14))
                                    .foregroundColor(.gray.opacity(0.4))
                            }
                            .padding()
                        }
                    }
                    .background(Color.gray.opacity(0.04))
                    .cornerRadius(10)
                }

                VStack(alignment: .leading, spacing: 16) {
                    Text(NSLocalizedString("アプリ情報", comment: ""))
                        .font(.system(size: 15, weight: .medium))
                        .foregroundColor(.gray.opacity(0.7))

                    VStack(spacing: 0) {
                        SettingRow(title: NSLocalizedString("バージョン", comment: ""), value: "1.0.0")
                        Divider()
                            .padding(.leading, 16)
                        SettingRow(title: NSLocalizedString("ビルド", comment: ""), value: "1")
                    }
                    .background(Color.gray.opacity(0.04))
                    .cornerRadius(10)
                }

                Spacer()
            }
            .padding(.horizontal, 20)
            .padding(.top, 80)
            .padding(.bottom, 100)
        }
        .background(Color.white)
        .fullScreenCover(isPresented: $showPremiumPurchase) {
            PremiumPurchaseView()
        }
        .fullScreenCover(isPresented: $showNotificationSettings) {
            NotificationSettingsView()
        }
    }
}

struct SettingRow: View {
    let title: String
    let value: String

    var body: some View {
        HStack {
            Text(title)
                .font(.system(size: 16))
                .foregroundColor(.black)

            Spacer()

            Text(value)
                .font(.system(size: 16))
                .foregroundColor(.gray.opacity(0.6))
        }
        .padding()
    }
}
