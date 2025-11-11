//
//  OnboardingView.swift
//  StockRulebook
//
//  Created by ThothChildren on 2025/10/25.
//

import SwiftUI
import AppTrackingTransparency
import UserNotifications

struct OnboardingView: View {
    @StateObject private var userSettingsRepository = UserSettingsRepository()
    @StateObject private var ruleRepository = RulePolicyRepository()
    @State private var currentStep = 0
    @State private var selectedInvestmentStyles: Set<String> = []
    @State private var selectedPolicies: Set<String> = []
    @State private var showPremiumIntro = false
    @Binding var isOnboardingComplete: Bool

    let investmentStyles = [
        (NSLocalizedString("短期", comment: ""), NSLocalizedString("スイングトレード、デイトレード", comment: "")),
        (NSLocalizedString("中期", comment: ""), NSLocalizedString("数週間から数ヶ月保有", comment: "")),
        (NSLocalizedString("長期", comment: ""), NSLocalizedString("長期投資、バイ&ホールド", comment: "")),
        (NSLocalizedString("成長株", comment: ""), NSLocalizedString("高成長企業への投資", comment: "")),
        (NSLocalizedString("バリュー株", comment: ""), NSLocalizedString("割安株投資", comment: "")),
        (NSLocalizedString("高配当", comment: ""), NSLocalizedString("配当重視の投資", comment: ""))
    ]

    let recommendedPolicies = [
        NSLocalizedString("損切りライン-10%", comment: ""),
        NSLocalizedString("ポートフォリオ1銘柄10%以内", comment: ""),
        NSLocalizedString("PER15倍以下", comment: ""),
        NSLocalizedString("配当利回り4%以上", comment: ""),
        NSLocalizedString("ゴールデンクロス", comment: ""),
        NSLocalizedString("RSI30以下で買い", comment: ""),
        NSLocalizedString("増収増益銘柄", comment: ""),
        NSLocalizedString("自己資本比率50%以上", comment: ""),
        NSLocalizedString("デッドクロス", comment: ""),
        NSLocalizedString("トレーリングストップ", comment: "")
    ]

    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [Color.white, Color.gray.opacity(0.05)]),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {
                if currentStep == 0 {
                    welcomeStep
                } else if currentStep == 1 {
                    rulesExplanationStep
                } else if currentStep == 2 {
                    tradeRecordingStep
                } else if currentStep == 3 {
                    diaryExplanationStep
                } else if currentStep == 4 {
                    investmentStyleStep
                } else if currentStep == 5 {
                    policySelectionStep
                } else {
                    finalStep
                }
            }
        }
        .fullScreenCover(isPresented: $showPremiumIntro) {
            PremiumIntroView(onDismiss: {
                showPremiumIntro = false
                requestNotifications()
                isOnboardingComplete = true
            })
        }
    }

    private var welcomeStep: some View {
        VStack(spacing: 40) {
            Spacer()

            VStack(spacing: 20) {
                Image(systemName: "chart.line.uptrend.xyaxis.circle.fill")
                    .font(.system(size: 90))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [Color.blue, Color.blue.opacity(0.6)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )

                VStack(spacing: 12) {
                    Text(NSLocalizedString("StockRulebook", comment: ""))
                        .font(.system(size: 32, weight: .bold))
                        .foregroundColor(.black)

                    Text(NSLocalizedString("投資のルールを記録し、\n振り返りながら成長する", comment: ""))
                        .font(.system(size: 16, weight: .regular))
                        .foregroundColor(.gray.opacity(0.7))
                        .multilineTextAlignment(.center)
                        .lineSpacing(6)
                }
            }

            Spacer()

            Button(action: {
                withAnimation(.easeInOut(duration: 0.3)) {
                    currentStep = 1
                }
            }) {
                Text(NSLocalizedString("はじめる", comment: ""))
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(
                        LinearGradient(
                            colors: [Color.blue, Color.blue.opacity(0.8)],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .cornerRadius(12)
            }
            .padding(.horizontal, 40)
            .padding(.bottom, 50)
        }
    }

    private var investmentStyleStep: some View {
        VStack(spacing: 0) {
            VStack(alignment: .leading, spacing: 12) {
                Text(NSLocalizedString("投資スタイル", comment: ""))
                    .font(.system(size: 30, weight: .bold))
                    .foregroundColor(.black)

                Text(NSLocalizedString("複数選択可能です", comment: ""))
                    .font(.system(size: 15))
                    .foregroundColor(.gray.opacity(0.6))
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 28)
            .padding(.top, 70)
            .padding(.bottom, 30)

            ScrollView {
                VStack(spacing: 14) {
                    ForEach(investmentStyles, id: \.0) { style in
                        StyleSelectionCard(
                            title: style.0,
                            description: style.1,
                            isSelected: selectedInvestmentStyles.contains(style.0)
                        ) {
                            if selectedInvestmentStyles.contains(style.0) {
                                selectedInvestmentStyles.remove(style.0)
                            } else {
                                selectedInvestmentStyles.insert(style.0)
                            }
                        }
                    }
                }
                .padding(.horizontal, 28)
            }

            VStack(spacing: 12) {
                Button(action: {
                    withAnimation(.easeInOut(duration: 0.3)) {
                        currentStep = 5
                    }
                }) {
                    Text(selectedInvestmentStyles.isEmpty ? NSLocalizedString("スキップ", comment: "") : NSLocalizedString("次へ", comment: ""))
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(
                            LinearGradient(
                                colors: [Color.blue, Color.blue.opacity(0.8)],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .cornerRadius(12)
                }

                if selectedInvestmentStyles.isEmpty {
                    Text(NSLocalizedString("後で設定できます", comment: ""))
                        .font(.system(size: 13))
                        .foregroundColor(.gray.opacity(0.5))
                }
            }
            .padding(.horizontal, 40)
            .padding(.vertical, 30)
        }
    }

    private var rulesExplanationStep: some View {
        VStack(spacing: 40) {
            Spacer()

            VStack(spacing: 32) {
                Image(systemName: "pin.circle.fill")
                    .font(.system(size: 80))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [Color.orange, Color.orange.opacity(0.7)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )

                VStack(spacing: 20) {
                    Text(NSLocalizedString("投資の掟を作ろう", comment: ""))
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(.black)

                    VStack(alignment: .leading, spacing: 16) {
                        HStack(alignment: .top, spacing: 12) {
                            Image(systemName: "1.circle.fill")
                                .font(.system(size: 24))
                                .foregroundColor(.blue)

                            VStack(alignment: .leading, spacing: 4) {
                                Text(NSLocalizedString("ルールを登録", comment: ""))
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(.black)
                                Text(NSLocalizedString("自分の投資ルールを記録", comment: ""))
                                    .font(.system(size: 14))
                                    .foregroundColor(.gray.opacity(0.7))
                            }
                        }

                        HStack(alignment: .top, spacing: 12) {
                            Image(systemName: "pin.fill")
                                .font(.system(size: 24))
                                .foregroundColor(.orange)

                            VStack(alignment: .leading, spacing: 4) {
                                Text(NSLocalizedString("ピン留めで強調", comment: ""))
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(.black)
                                Text(NSLocalizedString("大切なルールはピン留めして通知", comment: ""))
                                    .font(.system(size: 14))
                                    .foregroundColor(.gray.opacity(0.7))
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                }
            }

            Spacer()

            Button(action: {
                withAnimation(.easeInOut(duration: 0.3)) {
                    currentStep = 2
                }
            }) {
                Text(NSLocalizedString("次へ", comment: ""))
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(
                        LinearGradient(
                            colors: [Color.blue, Color.blue.opacity(0.8)],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .cornerRadius(12)
            }
            .padding(.horizontal, 40)
            .padding(.bottom, 50)
        }
    }

    private var tradeRecordingStep: some View {
        VStack(spacing: 40) {
            Spacer()

            VStack(spacing: 32) {
                Image(systemName: "yensign.circle.fill")
                    .font(.system(size: 80))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [Color.green, Color.green.opacity(0.7)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )

                VStack(spacing: 20) {
                    Text(NSLocalizedString("取引を記録しよう", comment: ""))
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(.black)

                    VStack(alignment: .leading, spacing: 16) {
                        HStack(alignment: .top, spacing: 12) {
                            Image(systemName: "1.circle.fill")
                                .font(.system(size: 24))
                                .foregroundColor(.blue)

                            VStack(alignment: .leading, spacing: 4) {
                                Text(NSLocalizedString("取引を記録", comment: ""))
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(.black)
                                Text(NSLocalizedString("売買の取引を記録できる", comment: ""))
                                    .font(.system(size: 14))
                                    .foregroundColor(.gray.opacity(0.7))
                            }
                        }

                        HStack(alignment: .top, spacing: 12) {
                            Image(systemName: "link.circle.fill")
                                .font(.system(size: 24))
                                .foregroundColor(.purple)

                            VStack(alignment: .leading, spacing: 4) {
                                Text(NSLocalizedString("ルールに紐づけ", comment: ""))
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(.black)
                                Text(NSLocalizedString("どのルールに従ったか記録して振り返り", comment: ""))
                                    .font(.system(size: 14))
                                    .foregroundColor(.gray.opacity(0.7))
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                }
            }

            Spacer()

            Button(action: {
                withAnimation(.easeInOut(duration: 0.3)) {
                    currentStep = 3
                }
            }) {
                Text(NSLocalizedString("次へ", comment: ""))
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(
                        LinearGradient(
                            colors: [Color.blue, Color.blue.opacity(0.8)],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .cornerRadius(12)
            }
            .padding(.horizontal, 40)
            .padding(.bottom, 50)
        }
    }

    private var diaryExplanationStep: some View {
        VStack(spacing: 40) {
            Spacer()

            VStack(spacing: 32) {
                Image(systemName: "book.fill")
                    .font(.system(size: 80))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [Color.purple, Color.purple.opacity(0.7)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )

                VStack(spacing: 20) {
                    Text(NSLocalizedString("日記で振り返り", comment: ""))
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(.black)

                    VStack(alignment: .leading, spacing: 16) {
                        HStack(alignment: .top, spacing: 12) {
                            Image(systemName: "1.circle.fill")
                                .font(.system(size: 24))
                                .foregroundColor(.purple)

                            VStack(alignment: .leading, spacing: 4) {
                                Text(NSLocalizedString("日記を記録", comment: ""))
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(.black)
                                Text(NSLocalizedString("市場の動きや感情を記録", comment: ""))
                                    .font(.system(size: 14))
                                    .foregroundColor(.gray.opacity(0.7))
                            }
                        }

                        HStack(alignment: .top, spacing: 12) {
                            Image(systemName: "link.circle.fill")
                                .font(.system(size: 24))
                                .foregroundColor(.blue)

                            VStack(alignment: .leading, spacing: 4) {
                                Text(NSLocalizedString("取引やルールと関連付け", comment: ""))
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(.black)
                                Text(NSLocalizedString("振り返りを体系的に整理", comment: ""))
                                    .font(.system(size: 14))
                                    .foregroundColor(.gray.opacity(0.7))
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                }
            }

            Spacer()

            Button(action: {
                withAnimation(.easeInOut(duration: 0.3)) {
                    currentStep = 4
                }
            }) {
                Text(NSLocalizedString("次へ", comment: ""))
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(
                        LinearGradient(
                            colors: [Color.blue, Color.blue.opacity(0.8)],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .cornerRadius(12)
            }
            .padding(.horizontal, 40)
            .padding(.bottom, 50)
        }
    }

    private var policySelectionStep: some View {
        VStack(spacing: 0) {
            VStack(alignment: .leading, spacing: 12) {
                Text(NSLocalizedString("おすすめルール", comment: ""))
                    .font(.system(size: 30, weight: .bold))
                    .foregroundColor(.black)

                Text(NSLocalizedString("気になるルールを選択", comment: ""))
                    .font(.system(size: 15))
                    .foregroundColor(.gray.opacity(0.6))
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 28)
            .padding(.top, 70)
            .padding(.bottom, 30)

            ScrollView {
                VStack(spacing: 12) {
                    ForEach(recommendedPolicies, id: \.self) { policy in
                        PolicySelectionCard(
                            title: policy,
                            isSelected: selectedPolicies.contains(policy)
                        ) {
                            if selectedPolicies.contains(policy) {
                                selectedPolicies.remove(policy)
                            } else {
                                selectedPolicies.insert(policy)
                            }
                        }
                    }
                }
                .padding(.horizontal, 28)
            }

            Button(action: {
                withAnimation(.easeInOut(duration: 0.3)) {
                    currentStep = 6
                }
            }) {
                Text(NSLocalizedString("次へ", comment: ""))
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(
                        LinearGradient(
                            colors: [Color.blue, Color.blue.opacity(0.8)],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .cornerRadius(12)
            }
            .padding(.horizontal, 40)
            .padding(.vertical, 30)
        }
    }

    private var finalStep: some View {
        VStack(spacing: 40) {
            Spacer()

            VStack(spacing: 24) {
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 90))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [Color.green, Color.green.opacity(0.7)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )

                VStack(spacing: 12) {
                    Text(NSLocalizedString("準備完了", comment: ""))
                        .font(.system(size: 32, weight: .bold))
                        .foregroundColor(.black)

                    Text(NSLocalizedString("投資を始めましょう", comment: ""))
                        .font(.system(size: 16, weight: .regular))
                        .foregroundColor(.gray.opacity(0.7))
                }
            }

            Spacer()

            Button(action: {
                completeOnboarding()
            }) {
                Text(NSLocalizedString("始める", comment: ""))
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(
                        LinearGradient(
                            colors: [Color.blue, Color.blue.opacity(0.8)],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .cornerRadius(12)
            }
            .padding(.horizontal, 40)
            .padding(.bottom, 50)
        }
    }

    private func completeOnboarding() {
        // 投資スタイルを保存
        let styleString = selectedInvestmentStyles.joined(separator: ", ")
        userSettingsRepository.updateInvestmentStyle(styleString)

        // 選択されたポリシーのみを有効化
        let allRules = ruleRepository.fetchAllRules()
        for rule in allRules {
            rule.isActive = false  // まず全て無効化
        }

        for policy in selectedPolicies {
            if let rule = allRules.first(where: { $0.title == policy }) {
                rule.isActive = true
                ruleRepository.updateRule(rule)
            }
        }

        // チュートリアル完了
        userSettingsRepository.completeTutorial()

        // ATTダイアログとプレミアム紹介を表示
        // 2秒待ってからATTを表示（App Store reviewガイドライン準拠）
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            requestTracking()
        }

        // プレミアム紹介を表示
        showPremiumIntro = true
    }

    private func requestTracking() {
        #if !targetEnvironment(simulator)
        if #available(iOS 14, *) {
            let status = ATTrackingManager.trackingAuthorizationStatus
            // 未確認の場合のみリクエスト
            if status == .notDetermined {
                ATTrackingManager.requestTrackingAuthorization { status in
                    print("ATT status: \(status.rawValue)")
                }
            }
        }
        #endif
    }

    private func requestNotifications() {
        // 数秒待ってから通知許可をリクエスト
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { granted, error in
                if granted {
                    print("Notification permission granted")
                } else if let error = error {
                    print("Notification permission error: \(error.localizedDescription)")
                }
            }
        }
    }
}

struct PremiumIntroView: View {
    let onDismiss: () -> Void
    @State private var showPremiumPurchase = false

    var body: some View {
        ZStack {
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

            VStack(spacing: 40) {
                Spacer()

                VStack(spacing: 32) {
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

                    VStack(spacing: 20) {
                        Text(NSLocalizedString("PREMIUM", comment: ""))
                            .font(.system(size: 14, weight: .bold))
                            .tracking(4)
                            .foregroundColor(.white.opacity(0.5))

                        Text(NSLocalizedString("広告なしで快適に", comment: ""))
                            .font(.system(size: 26, weight: .bold))
                            .foregroundColor(.white)

                        VStack(alignment: .leading, spacing: 16) {
                            HStack(spacing: 12) {
                                Image(systemName: "eye.slash.fill")
                                    .font(.system(size: 20))
                                    .foregroundColor(.white.opacity(0.9))
                                    .frame(width: 32)

                                Text(NSLocalizedString("広告なし", comment: ""))
                                    .font(.system(size: 16, weight: .medium))
                                    .foregroundColor(.white.opacity(0.9))
                            }

                            Text(NSLocalizedString("プレミアム会員なら広告は一切表示されません", comment: ""))
                                .font(.system(size: 14))
                                .foregroundColor(.white.opacity(0.6))
                                .padding(.leading, 44)
                        }
                        .padding(.horizontal, 32)
                    }
                }

                Spacer()

                VStack(spacing: 16) {
                    Button(action: {
                        showPremiumPurchase = true
                    }) {
                        Text(NSLocalizedString("プレミアムを購入", comment: ""))
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundColor(.black)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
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
                            .cornerRadius(12)
                    }

                    Button(action: onDismiss) {
                        Text(NSLocalizedString("無料で始める", comment: ""))
                            .font(.system(size: 14))
                            .foregroundColor(.white.opacity(0.6))
                    }
                }
                .padding(.horizontal, 40)
                .padding(.bottom, 50)
            }
        }
        .fullScreenCover(isPresented: $showPremiumPurchase) {
            PremiumPurchaseView()
        }
    }
}

struct StyleSelectionCard: View {
    let title: String
    let description: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack {
                VStack(alignment: .leading, spacing: 6) {
                    Text(title)
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(.black)

                    Text(description)
                        .font(.system(size: 14))
                        .foregroundColor(.gray.opacity(0.6))
                }

                Spacer()

                ZStack {
                    Circle()
                        .stroke(isSelected ? Color.blue : Color.gray.opacity(0.3), lineWidth: 2)
                        .frame(width: 24, height: 24)

                    if isSelected {
                        Circle()
                            .fill(Color.blue)
                            .frame(width: 12, height: 12)
                    }
                }
            }
            .padding(18)
            .background(Color.white)
            .cornerRadius(12)
            .shadow(color: isSelected ? Color.blue.opacity(0.15) : Color.black.opacity(0.04), radius: isSelected ? 10 : 6, x: 0, y: 2)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

struct PolicySelectionCard: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack {
                Text(title)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.black)

                Spacer()

                ZStack {
                    Circle()
                        .stroke(isSelected ? Color.blue : Color.gray.opacity(0.3), lineWidth: 2)
                        .frame(width: 22, height: 22)

                    if isSelected {
                        Image(systemName: "checkmark")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(.blue)
                    }
                }
            }
            .padding(16)
            .background(Color.white)
            .cornerRadius(10)
            .shadow(color: isSelected ? Color.blue.opacity(0.1) : Color.black.opacity(0.03), radius: isSelected ? 8 : 4, x: 0, y: 2)
        }
        .buttonStyle(PlainButtonStyle())
    }
}
