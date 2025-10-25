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
    @State private var selectedTab = 0
    @State private var activeRules: [RulePolicy] = []
    @State private var failedRules: [RulePolicy] = []
    @State private var selectedRule: RulePolicy?
    @State private var showAddRule = false
    @State private var showSearch = false
    @State private var searchText = ""
    @State private var searchResults: [RulePolicy] = []

    var body: some View {
        ZStack {
            VStack(spacing: 0) {
                if !showSearch {
                    VStack(spacing: 20) {
                        InvestmentSummaryCard(totalProfit: tradeRepository.calculateTotalProfit())

                        HStack(spacing: 0) {
                            TabButton(title: "有効", isSelected: selectedTab == 0) {
                                selectedTab = 0
                            }

                            TabButton(title: "失敗", isSelected: selectedTab == 1) {
                                selectedTab = 1
                            }
                        }
                        .background(Color.gray.opacity(0.05))
                        .cornerRadius(10)
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 60)
                }

                if showSearch {
                    VStack(spacing: 16) {
                        HStack {
                            Button(action: {
                                showSearch = false
                                searchText = ""
                                searchResults = []
                            }) {
                                Image(systemName: "chevron.left")
                                    .font(.system(size: 18, weight: .semibold))
                                    .foregroundColor(.blue)
                            }

                            HStack {
                                Image(systemName: "magnifyingglass")
                                    .foregroundColor(.gray.opacity(0.5))

                                TextField("ルール・ポリシーを検索", text: $searchText)
                                    .font(.system(size: 16))
                                    .onChange(of: searchText) { newValue in
                                        performSearch(query: newValue)
                                    }

                                if !searchText.isEmpty {
                                    Button(action: {
                                        searchText = ""
                                        searchResults = []
                                    }) {
                                        Image(systemName: "xmark.circle.fill")
                                            .foregroundColor(.gray.opacity(0.5))
                                    }
                                }
                            }
                            .padding(12)
                            .background(Color.gray.opacity(0.05))
                            .cornerRadius(10)
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 60)

                    if searchResults.isEmpty && !searchText.isEmpty {
                        VStack(spacing: 12) {
                            Image(systemName: "magnifyingglass")
                                .font(.system(size: 48))
                                .foregroundColor(.gray.opacity(0.25))
                                .padding(.top, 60)

                            Text("検索結果なし")
                                .font(.system(size: 17, weight: .medium))
                                .foregroundColor(.gray.opacity(0.6))
                        }
                        .frame(maxHeight: .infinity)
                    } else if searchResults.isEmpty {
                        VStack(spacing: 12) {
                            Image(systemName: "text.magnifyingglass")
                                .font(.system(size: 48))
                                .foregroundColor(.gray.opacity(0.25))
                                .padding(.top, 60)

                            Text("ルール・ポリシーを検索")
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
                    if selectedTab == 0 {
                        if activeRules.isEmpty {
                            VStack(spacing: 20) {
                                Spacer()

                                Image(systemName: "chart.line.uptrend.xyaxis")
                                    .font(.system(size: 56))
                                    .foregroundColor(.gray.opacity(0.25))

                                Text("有効なルールがありません")
                                    .font(.system(size: 17, weight: .medium))
                                    .foregroundColor(.gray.opacity(0.6))

                                Spacer()
                            }
                            .frame(maxHeight: .infinity)
                        } else {
                            ScrollView {
                                LazyVStack(spacing: 14) {
                                    ForEach(activeRules, id: \.id) { rule in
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
                        if failedRules.isEmpty {
                            VStack(spacing: 20) {
                                Spacer()

                                Image(systemName: "checkmark.circle")
                                    .font(.system(size: 56))
                                    .foregroundColor(.gray.opacity(0.25))

                                Text("失敗ルールがありません")
                                    .font(.system(size: 17, weight: .medium))
                                    .foregroundColor(.gray.opacity(0.6))

                                Spacer()
                            }
                            .frame(maxHeight: .infinity)
                        } else {
                            ScrollView {
                                LazyVStack(spacing: 14) {
                                    ForEach(failedRules, id: \.id) { rule in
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

            if !showSearch {
                VStack {
                    Spacer()
                    HStack {
                        Button(action: {
                            showSearch = true
                        }) {
                            Image(systemName: "magnifyingglass")
                                .font(.system(size: 24, weight: .medium))
                                .foregroundColor(.white)
                                .frame(width: 60, height: 60)
                                .background(
                                    Circle()
                                        .fill(Color.gray.opacity(0.6))
                                        .shadow(color: Color.black.opacity(0.15), radius: 12, x: 0, y: 6)
                                )
                        }
                        .padding(.leading, 24)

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
                    }
                    .padding(.bottom, 100)
                }
            }
        }
        .background(Color.white)
        .onAppear {
            refreshRules()
        }
        .fullScreenCover(item: $selectedRule) { rule in
            RuleDetailView(rule: rule)
                .onDisappear {
                    refreshRules()
                }
        }
        .fullScreenCover(isPresented: $showAddRule) {
            AddRuleView()
                .onDisappear {
                    refreshRules()
                }
        }
    }

    private func refreshRules() {
        activeRules = ruleRepository.fetchActiveRules()
        failedRules = ruleRepository.fetchFailedRules()
    }

    private func performSearch(query: String) {
        if query.isEmpty {
            searchResults = []
        } else {
            searchResults = ruleRepository.searchRules(query: query)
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
                    Text(rule.category ?? "その他")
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
                        Text("実績なし")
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
                    Text(rule.category ?? "その他")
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
                        Text("実績なし")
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

struct InvestmentSummaryCard: View {
    let totalProfit: Decimal

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 6) {
                Text("投資成績")
                    .font(.system(size: 14))
                    .foregroundColor(.gray.opacity(0.6))

                Text("¥\(formatNumber(totalProfit))")
                    .font(.system(size: 26, weight: .bold))
                    .foregroundColor(totalProfit >= 0 ? .green : .red)
            }

            Spacer()

            Image(systemName: totalProfit >= 0 ? "arrow.up.circle.fill" : "arrow.down.circle.fill")
                .font(.system(size: 44))
                .foregroundColor(totalProfit >= 0 ? .green.opacity(0.8) : .red.opacity(0.8))
        }
        .padding(20)
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.04), radius: 8, x: 0, y: 2)
    }

    private func formatNumber(_ number: Decimal) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = ","
        formatter.positivePrefix = "+"
        return formatter.string(from: NSDecimalNumber(decimal: number)) ?? "0"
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
