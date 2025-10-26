//
//  OnboardingView.swift
//  StockRulebook
//
//  Created by ThothChildren on 2025/10/25.
//

import SwiftUI

struct OnboardingView: View {
    @StateObject private var userSettingsRepository = UserSettingsRepository()
    @StateObject private var ruleRepository = RulePolicyRepository()
    @State private var currentStep = 0
    @State private var selectedInvestmentStyles: Set<String> = []
    @State private var selectedPolicies: Set<String> = []
    @Binding var isOnboardingComplete: Bool

    let investmentStyles = [
        ("短期", "スイングトレード、デイトレード"),
        ("中期", "数週間から数ヶ月保有"),
        ("長期", "長期投資、バイ&ホールド"),
        ("成長株", "高成長企業への投資"),
        ("バリュー株", "割安株投資"),
        ("高配当", "配当重視の投資")
    ]

    let recommendedPolicies = [
        "損切りライン-10%",
        "ポートフォリオ1銘柄10%以内",
        "PER15倍以下",
        "配当利回り4%以上",
        "ゴールデンクロス",
        "RSI30以下で買い",
        "増収増益銘柄",
        "自己資本比率50%以上",
        "デッドクロス",
        "トレーリングストップ"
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
                    investmentStyleStep
                } else if currentStep == 2 {
                    policySelectionStep
                } else {
                    finalStep
                }
            }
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
                        currentStep = 2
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

        // オンボーディング完了
        isOnboardingComplete = true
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
