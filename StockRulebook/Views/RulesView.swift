//
//  RulesView.swift
//  StockRulebook
//
//  Created by ThothChildren on 2025/10/25.
//

import SwiftUI

struct RulesView: View {
    @StateObject private var ruleRepository = RulePolicyRepository()
    @StateObject private var tradeRepository = TradeRepository()
    @StateObject private var revenueCatManager = RevenueCatManager.shared
    @State private var selectedTab = 0
    @State private var activeRules: [RulePolicy] = []
    @State private var failedRules: [RulePolicy] = []
    @State private var selectedRule: RulePolicy?
    @State private var showAddRule = false
    @State private var searchText = ""
    @State private var selectedCategory = NSLocalizedString("全て", comment: "")
    @State private var showAppReviewPrompt = false
    @State private var previousRuleCount = 0

    var categories: [String] {
        var cats = [NSLocalizedString("全て", comment: "")]
        cats.append(contentsOf: Set(PresetPolicies.policies.map { $0.category }).sorted())
        return cats
    }

    var body: some View {
        ZStack {
            VStack(spacing: 0) {
                // Search and Filter Section
                VStack(spacing: 16) {
                    // Search Bar
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.gray.opacity(0.5))

                        TextField(NSLocalizedString("ルール・ポリシーを検索", comment: ""), text: $searchText)
                            .font(.system(size: 16))

                        if !searchText.isEmpty {
                            Button(action: {
                                searchText = ""
                            }) {
                                Image(systemName: "xmark.circle.fill")
                                    .foregroundColor(.gray.opacity(0.5))
                            }
                        }
                    }
                    .padding(12)
                    .background(Color.gray.opacity(0.05))
                    .cornerRadius(10)

                    // Category Filter
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            ForEach(categories, id: \.self) { category in
                                Button(action: {
                                    selectedCategory = category
                                }) {
                                    Text(NSLocalizedString(category, comment: ""))
                                        .font(.system(size: 13, weight: .medium))
                                        .foregroundColor(selectedCategory == category ? .white : .gray.opacity(0.7))
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 6)
                                        .background(
                                            selectedCategory == category ?
                                            Color.blue : Color.gray.opacity(0.1)
                                        )
                                        .cornerRadius(16)
                                }
                            }
                        }
                    }

                    // Tab Selection
                    HStack(spacing: 0) {
                        TabButton(title: NSLocalizedString("有効", comment: ""), isSelected: selectedTab == 0) {
                            selectedTab = 0
                        }

                        TabButton(title: NSLocalizedString("失敗", comment: ""), isSelected: selectedTab == 1) {
                            selectedTab = 1
                        }
                    }
                    .background(Color.gray.opacity(0.05))
                    .cornerRadius(10)
                }
                .padding(.horizontal, 20)
                .padding(.top, 60)
                .padding(.bottom, 16)

                if !revenueCatManager.isPremium {
                    VStack{
                        VStack{
                            AdMobBannerView()
                        }.frame(height:50)
                        Spacer()
                    }.frame(height:80)
                }

                // Content
                if !searchText.isEmpty {
                    let searchResults = performSearch(query: searchText)

                    if searchResults.isEmpty {
                        VStack(spacing: 12) {
                            Image(systemName: "magnifyingglass")
                                .font(.system(size: 48))
                                .foregroundColor(.gray.opacity(0.25))
                                .padding(.top, 60)

                            Text(NSLocalizedString("検索結果なし", comment: ""))
                                .font(.system(size: 17, weight: .medium))
                                .foregroundColor(.gray.opacity(0.6))
                        }
                        .frame(maxHeight: .infinity)
                    } else {
                        ScrollView {
                            LazyVStack(spacing: 14) {
                                ForEach(searchResults, id: \.id) { rule in
                                    StylishRulePolicyCard(rule: rule)
                                        .onTapGesture {
                                            selectedRule = rule
                                        }
                                }
                            }
                            .padding(.horizontal, 20)
                            .padding(.top, 20)
                            .padding(.bottom, 100)
                        }
                    }
                } else {
                    let filteredActiveRules = filterRulesByCategory(activeRules)
                    let filteredFailedRules = filterRulesByCategory(failedRules)

                    if selectedTab == 0 {
                        if filteredActiveRules.isEmpty {
                                VStack(spacing: 20) {
                                    Spacer()

                                    Image(systemName: "chart.line.uptrend.xyaxis")
                                        .font(.system(size: 56))
                                        .foregroundColor(.gray.opacity(0.25))

                                    Text(NSLocalizedString("有効なルールがありません", comment: ""))
                                        .font(.system(size: 17, weight: .medium))
                                        .foregroundColor(.gray.opacity(0.6))

                                    Spacer()
                                }
                                .frame(maxHeight: .infinity)
                        } else {
                            ScrollView {
                                LazyVStack(spacing: 14) {
                                    ForEach(filteredActiveRules, id: \.id) { rule in
                                        StylishRulePolicyCard(rule: rule)
                                            .onTapGesture {
                                                selectedRule = rule
                                            }
                                    }
                                }
                                .padding(.horizontal, 20)
                                .padding(.top, 20)
                                .padding(.bottom, 100)
                            }
                        }
                    } else {
                        if filteredFailedRules.isEmpty {
                                VStack(spacing: 20) {
                                    Spacer()

                                    Image(systemName: "checkmark.circle")
                                        .font(.system(size: 56))
                                        .foregroundColor(.gray.opacity(0.25))

                                    Text(NSLocalizedString("失敗ルールがありません", comment: ""))
                                        .font(.system(size: 17, weight: .medium))
                                        .foregroundColor(.gray.opacity(0.6))

                                    Spacer()
                                }
                                .frame(maxHeight: .infinity)
                        } else {
                            ScrollView {
                                LazyVStack(spacing: 14) {
                                    ForEach(filteredFailedRules, id: \.id) { rule in
                                        FailedStylishRuleCard(rule: rule)
                                            .onTapGesture {
                                                selectedRule = rule
                                            }
                                    }
                                }
                                .padding(.horizontal, 20)
                                .padding(.top, 20)
                                .padding(.bottom, 100)
                            }
                        }
                    }
                }
            }
            .background(Color.white)

            // Add Rule Button (Overlaid)
            VStack {
                Spacer()
                HStack {
                    Spacer()

                    Button(action: {
                        showAddRule = true
                    }) {
                        Image(systemName: "plus")
                            .font(.system(size: 24, weight: .medium))
                            .foregroundColor(.white)
                            .frame(width: 60, height: 60)
                            .background(
                                Circle()
                                    .fill(Color.blue)
                                    .shadow(color: Color.blue.opacity(0.3), radius: 12, x: 0, y: 6)
                            )
                    }
                    .padding(.trailing, 24)
                    .padding(.bottom, 100)
                }
            }
        }
        .onAppear {
            refreshRules()
            previousRuleCount = ruleRepository.fetchAllRules().count
        }
        .fullScreenCover(item: $selectedRule) { rule in
            RuleDetailView(rule: rule)
                .onDisappear {
                    refreshRules()
                }
        }
        .fullScreenCover(isPresented: $showAddRule) {
            PresetRuleSelectorView()
                .onDisappear {
                    let newRuleCount = ruleRepository.fetchAllRules().count
                    refreshRules()

                    // 最初のルール追加後、満足度確認ダイアログを表示
                    if shouldShowAppReviewPrompt(previousCount: previousRuleCount, newCount: newRuleCount) {
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                            showAppReviewPrompt = true
                            UserDefaults.standard.set(true, forKey: "hasShownAppReviewPrompt")
                        }
                    }
                    previousRuleCount = newRuleCount
                }
        }
        .overlay(
            Group {
                if showAppReviewPrompt {
                    AppReviewPromptView(isPresented: $showAppReviewPrompt)
                }
            }
        )
    }

    private func refreshRules() {
        activeRules = ruleRepository.fetchActiveRules()
        failedRules = ruleRepository.fetchFailedRules()
    }

    private func shouldShowAppReviewPrompt(previousCount: Int, newCount: Int) -> Bool {
        // チュートリアルが完了している
        guard UserDefaults.standard.bool(forKey: "hasCompletedTutorial") else {
            return false
        }

        // まだ満足度確認ダイアログを表示していない
        guard !UserDefaults.standard.bool(forKey: "hasShownAppReviewPrompt") else {
            return false
        }

        // ルールが追加された（最初のルール）
        return previousCount == 0 && newCount > 0
    }

    private func performSearch(query: String) -> [RulePolicy] {
        if query.isEmpty {
            return []
        } else {
            return ruleRepository.searchRules(query: query)
        }
    }

    private func filterRulesByCategory(_ rules: [RulePolicy]) -> [RulePolicy] {
        if selectedCategory == NSLocalizedString("全て", comment: "") {
            return rules
        } else {
            return rules.filter { $0.category == selectedCategory }
        }
    }
}

struct StylishRulePolicyCard: View {
    let rule: RulePolicy
    @StateObject private var tradeRepository = TradeRepository()

    var body: some View {
        HStack(spacing: 0) {
            Rectangle()
                .fill(Color.blue)
                .frame(width: 4)

            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text(NSLocalizedString(rule.category ?? "その他", comment: ""))
                        .font(.system(size: 12, weight: .medium))
                        .tracking(0.3)
                        .foregroundColor(.blue.opacity(0.7))

                    Spacer()

                    let profit = tradeRepository.calculateProfitForRule(rule)
                    let hasTrades = !tradeRepository.fetchTradesForRule(rule).isEmpty

                    if hasTrades {
                        Text("\(profit >= 0 ? "+" : "")¥\(formatProfit(profit))")
                            .font(.system(size: 14, weight: .bold))
                            .tracking(0.3)
                            .foregroundColor(profit >= 0 ? .green.opacity(0.8) : .red.opacity(0.8))
                    } else {
                        Text(NSLocalizedString("実績なし", comment: ""))
                            .font(.system(size: 12, weight: .medium))
                            .tracking(0.3)
                            .foregroundColor(.gray.opacity(0.5))
                    }
                }

                Text(rule.title ?? "")
                    .font(.system(size: 17, weight: .semibold))
                    .tracking(0.3)
                    .foregroundColor(.black)

                if let description = rule.ruleDescription, !description.isEmpty {
                    Text(description)
                        .font(.system(size: 14))
                        .tracking(0.3)
                        .foregroundColor(.gray.opacity(0.7))
                        .lineLimit(2)
                        .lineSpacing(2)
                }
            }
            .padding(16)
        }
        .background(Color.white)
        .cornerRadius(10)
        .shadow(color: Color.black.opacity(0.04), radius: 8, x: 0, y: 2)
    }

    private func formatProfit(_ number: Decimal) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = ","
        return formatter.string(from: NSDecimalNumber(decimal: abs(number))) ?? "0"
    }
}

struct FailedStylishRuleCard: View {
    let rule: RulePolicy
    @StateObject private var tradeRepository = TradeRepository()

    var body: some View {
        HStack(spacing: 0) {
            Rectangle()
                .fill(Color.red)
                .frame(width: 4)

            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text(NSLocalizedString(rule.category ?? "その他", comment: ""))
                        .font(.system(size: 12, weight: .medium))
                        .tracking(0.3)
                        .foregroundColor(.red.opacity(0.7))

                    Spacer()

                    let profit = tradeRepository.calculateProfitForRule(rule)
                    let hasTrades = !tradeRepository.fetchTradesForRule(rule).isEmpty

                    if hasTrades {
                        Text("\(profit >= 0 ? "+" : "")¥\(formatProfit(profit))")
                            .font(.system(size: 14, weight: .bold))
                            .tracking(0.3)
                            .foregroundColor(profit >= 0 ? .green.opacity(0.8) : .red.opacity(0.8))
                    } else {
                        Text(NSLocalizedString("実績なし", comment: ""))
                            .font(.system(size: 12, weight: .medium))
                            .tracking(0.3)
                            .foregroundColor(.gray.opacity(0.5))
                    }
                }

                Text(rule.title ?? "")
                    .font(.system(size: 17, weight: .semibold))
                    .tracking(0.3)
                    .foregroundColor(.black)

                if let description = rule.ruleDescription, !description.isEmpty {
                    Text(description)
                        .font(.system(size: 14))
                        .tracking(0.3)
                        .foregroundColor(.gray.opacity(0.7))
                        .lineLimit(2)
                        .lineSpacing(2)
                }
            }
            .padding(16)
        }
        .background(Color.white)
        .cornerRadius(10)
        .shadow(color: Color.black.opacity(0.04), radius: 8, x: 0, y: 2)
    }

    private func formatProfit(_ number: Decimal) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = ","
        return formatter.string(from: NSDecimalNumber(decimal: abs(number))) ?? "0"
    }
}

struct TabButton: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 15, weight: isSelected ? .semibold : .regular))
                .foregroundColor(isSelected ? .blue : .gray)
                .padding(.vertical, 10)
                .frame(maxWidth: .infinity)
        }
    }
}
