//
//  RuleDetailView.swift
//  StockRulebook
//
//  Created by ThothChildren on 2025/10/25.
//

import SwiftUI

struct RuleDetailView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var rule: RulePolicy
    @StateObject private var tradeRepository = TradeRepository()
    @StateObject private var ruleRepository = RulePolicyRepository()
    @StateObject private var memoRepository = RuleMemoRepository()
    @State private var showAddTrade = false
    @State private var showLinkTrade = false
    @State private var showAddMemo = false
    @State private var memos: [RuleMemo] = []
    @State private var selectedTrade: Trade?

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Button(action: {
                    dismiss()
                }) {
                    Image(systemName: "xmark")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(.gray.opacity(0.6))
                }

                Spacer()

                Button(action: {
                    ruleRepository.toggleActive(rule)
                }) {
                    Text(rule.isActive ? "無効化" : "有効化")
                        .font(.system(size: 16, weight: .semibold))
                        .tracking(0.3)
                        .foregroundColor(rule.isActive ? .red.opacity(0.8) : .green.opacity(0.8))
                }
            }
            .padding()
            .background(Color.white)
            .overlay(
                Rectangle()
                    .frame(height: 1)
                    .foregroundColor(Color.gray.opacity(0.1)),
                alignment: .bottom
            )

            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    Image(systemName: "lightbulb.fill")
                        .font(.system(size: 56, weight: .thin))
                        .foregroundColor(.blue.opacity(0.3))
                        .frame(maxWidth: .infinity)
                        .padding(.top, 8)

                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Text(rule.category ?? "その他")
                                .font(.system(size: 13, weight: .medium))
                                .tracking(0.3)
                                .foregroundColor(.blue.opacity(0.8))
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                                .background(Color.blue.opacity(0.1))
                                .cornerRadius(16)

                            Spacer()

                            if rule.isActive {
                                HStack(spacing: 4) {
                                    Image(systemName: "checkmark.circle.fill")
                                        .font(.system(size: 12))
                                        .foregroundColor(.green.opacity(0.7))
                                    Text("有効")
                                        .font(.system(size: 13, weight: .medium))
                                        .tracking(0.3)
                                        .foregroundColor(.green.opacity(0.7))
                                }
                            } else {
                                HStack(spacing: 4) {
                                    Image(systemName: "xmark.circle.fill")
                                        .font(.system(size: 12))
                                        .foregroundColor(.gray.opacity(0.5))
                                    Text("無効")
                                        .font(.system(size: 13, weight: .medium))
                                        .tracking(0.3)
                                        .foregroundColor(.gray.opacity(0.5))
                                }
                            }
                        }

                        Text(rule.title ?? "")
                            .font(.system(size: 24, weight: .bold))
                            .tracking(0.5)
                            .foregroundColor(.black)

                        if let description = rule.ruleDescription, !description.isEmpty {
                            Text(description)
                                .font(.system(size: 15, weight: .regular))
                                .tracking(0.3)
                                .foregroundColor(.gray.opacity(0.8))
                                .lineSpacing(6)
                        }
                    }

                    Rectangle()
                        .fill(Color.gray.opacity(0.1))
                        .frame(height: 1)

                    // Trade Analysis Section
                    let trades = tradeRepository.fetchTradesForRule(rule)
                    if !trades.isEmpty {
                        VStack(alignment: .leading, spacing: 16) {
                            Text("取引分析")
                                .font(.system(size: 18, weight: .semibold))
                                .tracking(0.5)
                                .foregroundColor(.black)

                            let profit = tradeRepository.calculateProfitForRule(rule)
                            let totalInvested = tradeRepository.getTotalInvestedForRule(rule)
                            let totalReturned = tradeRepository.getTotalReturnedForRule(rule)
                            let counts = tradeRepository.getTradeCountsByTypeForRule(rule)
                            let successRate = tradeRepository.getSuccessRateForRule(rule)

                            VStack(spacing: 12) {
                                // Net Profit/Loss Card
                                HStack {
                                    VStack(alignment: .leading, spacing: 6) {
                                        Text("純損益")
                                            .font(.system(size: 13, weight: .medium))
                                            .tracking(0.5)
                                            .foregroundColor(.gray.opacity(0.7))

                                        HStack(spacing: 4) {
                                            Text("¥")
                                                .font(.system(size: 18, weight: .medium))
                                                .foregroundColor(profit >= 0 ? .green.opacity(0.8) : .red.opacity(0.8))
                                            Text(formatNumber(abs(profit)))
                                                .font(.system(size: 26, weight: .bold))
                                                .tracking(0.5)
                                                .foregroundColor(profit >= 0 ? .green.opacity(0.8) : .red.opacity(0.8))
                                        }

                                        if totalInvested > 0 {
                                            Text("\(successRate >= 0 ? "+" : "")\(String(format: "%.1f", successRate))%")
                                                .font(.system(size: 14, weight: .semibold))
                                                .tracking(0.3)
                                                .foregroundColor(successRate >= 0 ? .green.opacity(0.7) : .red.opacity(0.7))
                                        }
                                    }

                                    Spacer()

                                    Image(systemName: profit >= 0 ? "arrow.up.right.circle.fill" : "arrow.down.right.circle.fill")
                                        .font(.system(size: 40))
                                        .foregroundColor(profit >= 0 ? .green.opacity(0.3) : .red.opacity(0.3))
                                }
                                .padding()
                                .background(
                                    LinearGradient(
                                        colors: profit >= 0 ?
                                            [Color.green.opacity(0.05), Color.green.opacity(0.08)] :
                                            [Color.red.opacity(0.05), Color.red.opacity(0.08)],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .cornerRadius(12)

                                // Stats Grid
                                HStack(spacing: 12) {
                                    VStack(spacing: 8) {
                                        StatCard(
                                            label: "投資額",
                                            value: "¥\(formatNumber(totalInvested))",
                                            icon: "arrow.down.circle.fill",
                                            color: .blue
                                        )

                                        StatCard(
                                            label: "回収額",
                                            value: "¥\(formatNumber(totalReturned))",
                                            icon: "arrow.up.circle.fill",
                                            color: .purple
                                        )
                                    }

                                    VStack(spacing: 8) {
                                        StatCard(
                                            label: "買い取引",
                                            value: "\(counts.buys)件",
                                            icon: "cart.fill",
                                            color: .orange
                                        )

                                        StatCard(
                                            label: "売り取引",
                                            value: "\(counts.sells)件",
                                            icon: "banknote.fill",
                                            color: .teal
                                        )
                                    }
                                }
                            }
                        }

                        Rectangle()
                            .fill(Color.gray.opacity(0.1))
                            .frame(height: 1)
                    }

                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Text("メモ")
                                .font(.system(size: 18, weight: .semibold))
                                .tracking(0.5)
                                .foregroundColor(.black)

                            Spacer()

                            Button(action: {
                                showAddMemo = true
                            }) {
                                HStack(spacing: 4) {
                                    Image(systemName: "plus.circle.fill")
                                        .font(.system(size: 14))
                                    Text("追加")
                                        .font(.system(size: 14, weight: .medium))
                                        .tracking(0.3)
                                }
                                .foregroundColor(.blue.opacity(0.7))
                            }
                        }

                        if memos.isEmpty {
                            VStack(spacing: 8) {
                                Image(systemName: "note.text")
                                    .font(.system(size: 32, weight: .thin))
                                    .foregroundColor(.gray.opacity(0.2))

                                Text("まだメモがありません")
                                    .font(.system(size: 14, weight: .regular))
                                    .tracking(0.3)
                                    .foregroundColor(.gray.opacity(0.5))
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 32)
                        } else {
                            ForEach(memos, id: \.id) { memo in
                                MemoCard(memo: memo, onDelete: {
                                    memoRepository.deleteMemo(memo)
                                    refreshMemos()
                                })
                            }
                        }
                    }

                    Rectangle()
                        .fill(Color.gray.opacity(0.1))
                        .frame(height: 1)

                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Text("関連する取引")
                                .font(.system(size: 18, weight: .semibold))
                                .tracking(0.5)
                                .foregroundColor(.black)

                            Spacer()

                            Menu {
                                Button(action: {
                                    showLinkTrade = true
                                }) {
                                    Label("既存取引をリンク", systemImage: "link")
                                }

                                Button(action: {
                                    showAddTrade = true
                                }) {
                                    Label("新規取引を追加", systemImage: "plus.circle")
                                }
                            } label: {
                                HStack(spacing: 4) {
                                    Image(systemName: "plus.circle.fill")
                                        .font(.system(size: 14))
                                    Text("追加")
                                        .font(.system(size: 14, weight: .medium))
                                        .tracking(0.3)
                                }
                                .foregroundColor(.blue.opacity(0.7))
                            }
                        }

                        let trades = tradeRepository.fetchTradesForRule(rule)

                        if trades.isEmpty {
                            VStack(spacing: 8) {
                                Image(systemName: "chart.bar.xaxis")
                                    .font(.system(size: 32, weight: .thin))
                                    .foregroundColor(.gray.opacity(0.2))

                                Text("まだ取引がありません")
                                    .font(.system(size: 14, weight: .regular))
                                    .tracking(0.3)
                                    .foregroundColor(.gray.opacity(0.5))
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 32)
                        } else {
                            ForEach(trades, id: \.id) { trade in
                                TradeCard(trade: trade)
                                    .onTapGesture {
                                        selectedTrade = trade
                                    }
                            }
                        }
                    }

                    Rectangle()
                        .fill(Color.gray.opacity(0.1))
                        .frame(height: 1)

                    if rule.isFailed {
                        VStack(alignment: .leading, spacing: 12) {
                            HStack(spacing: 8) {
                                Image(systemName: "exclamationmark.triangle.fill")
                                    .font(.system(size: 16))
                                    .foregroundColor(.red.opacity(0.8))
                                Text("このルールは失敗としてマークされています")
                                    .font(.system(size: 14, weight: .medium))
                                    .tracking(0.3)
                                    .foregroundColor(.red.opacity(0.8))
                            }

                            Button(action: {
                                rule.isFailed = false
                                rule.isActive = true
                                ruleRepository.updateRule(rule)
                            }) {
                                Text("有効なルールに戻す")
                                    .font(.system(size: 14, weight: .medium))
                                    .tracking(0.3)
                                    .foregroundColor(.blue.opacity(0.8))
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 8)
                                    .background(Color.white)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 8)
                                            .stroke(Color.blue.opacity(0.3), lineWidth: 1.5)
                                    )
                                    .cornerRadius(8)
                            }
                        }
                        .padding()
                        .background(
                            LinearGradient(
                                colors: [Color.red.opacity(0.05), Color.red.opacity(0.08)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .cornerRadius(10)
                    } else {
                        Button(action: {
                            ruleRepository.markAsFailed(rule)
                        }) {
                            HStack(spacing: 6) {
                                Image(systemName: "xmark.circle")
                                    .font(.system(size: 14))
                                Text("失敗ルールとしてマーク")
                                    .font(.system(size: 14, weight: .medium))
                                    .tracking(0.3)
                            }
                            .foregroundColor(.red.opacity(0.7))
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.red.opacity(0.04))
                            .cornerRadius(10)
                        }
                    }
                }
                .padding(20)
            }
        }
        .background(Color.white)
        .onAppear {
            refreshMemos()
        }
        .fullScreenCover(isPresented: $showAddTrade) {
            AddTradeView(preselectedRule: rule)
                .onDisappear {
                    refreshMemos()
                }
        }
        .fullScreenCover(isPresented: $showLinkTrade) {
            TradeSelectorView(rule: rule)
        }
        .fullScreenCover(item: $selectedTrade) { trade in
            TradeDetailView(trade: trade)
        }
        .sheet(isPresented: $showAddMemo) {
            AddMemoView(rule: rule)
                .presentationDetents([.medium, .large])
                .presentationDragIndicator(.visible)
                .onDisappear {
                    refreshMemos()
                }
        }
    }

    private func refreshMemos() {
        memos = memoRepository.fetchMemosForRule(rule)
    }

    private func formatNumber(_ number: Decimal) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = ","
        return formatter.string(from: NSDecimalNumber(decimal: number)) ?? "0"
    }
}

struct TradeCard: View {
    let trade: Trade

    var body: some View {
        HStack(spacing: 0) {
            Rectangle()
                .fill(trade.tradeType == "購入" ? Color.blue.opacity(0.7) : Color.red.opacity(0.7))
                .frame(width: 4)

            HStack {
                VStack(alignment: .leading, spacing: 6) {
                    Text(trade.stockName ?? "")
                        .font(.system(size: 16, weight: .semibold))
                        .tracking(0.3)
                        .foregroundColor(.black)

                    Text(trade.tradeDate?.formatted(date: .abbreviated, time: .omitted) ?? "")
                        .font(.system(size: 13, weight: .regular))
                        .tracking(0.3)
                        .foregroundColor(.gray.opacity(0.6))
                }

                Spacer()

                VStack(alignment: .trailing, spacing: 6) {
                    Text(trade.tradeType ?? "")
                        .font(.system(size: 13, weight: .medium))
                        .tracking(0.3)
                        .foregroundColor(trade.tradeType == "購入" ? .blue.opacity(0.8) : .red.opacity(0.8))

                    if let amount = trade.amount as Decimal? {
                        Text("¥\(formatNumber(amount))")
                            .font(.system(size: 15, weight: .bold))
                            .tracking(0.3)
                            .foregroundColor(.black)
                    }
                }
            }
            .padding(14)
        }
        .background(Color.white)
        .cornerRadius(10)
        .shadow(color: Color.black.opacity(0.03), radius: 8, x: 0, y: 4)
    }

    private func formatNumber(_ number: Decimal) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = ","
        return formatter.string(from: NSDecimalNumber(decimal: number)) ?? "0"
    }
}

struct StatCard: View {
    let label: String
    let value: String
    let icon: String
    let color: Color

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(label)
                    .font(.system(size: 12, weight: .medium))
                    .tracking(0.5)
                    .foregroundColor(.gray.opacity(0.6))

                Text(value)
                    .font(.system(size: 15, weight: .bold))
                    .tracking(0.3)
                    .foregroundColor(.black)
            }

            Spacer()

            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundColor(color.opacity(0.4))
        }
        .padding(12)
        .background(Color.white)
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(color.opacity(0.15), lineWidth: 1.5)
        )
        .cornerRadius(8)
    }
}

struct MemoCard: View {
    let memo: RuleMemo
    let onDelete: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(memo.memoDate?.formatted(date: .abbreviated, time: .omitted) ?? "")
                    .font(.system(size: 13, weight: .medium))
                    .tracking(0.3)
                    .foregroundColor(.blue.opacity(0.7))

                Spacer()

                Button(action: onDelete) {
                    Image(systemName: "trash")
                        .font(.system(size: 14))
                        .foregroundColor(.red.opacity(0.6))
                }
            }

            Text(memo.content ?? "")
                .font(.system(size: 15, weight: .regular))
                .tracking(0.3)
                .foregroundColor(.gray.opacity(0.8))
                .lineSpacing(4)
        }
        .padding(14)
        .background(Color.white)
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color.gray.opacity(0.15), lineWidth: 1.5)
        )
        .cornerRadius(10)
    }
}

struct AddMemoView: View {
    @Environment(\.dismiss) var dismiss
    @StateObject private var memoRepository = RuleMemoRepository()

    let rule: RulePolicy

    @State private var content = ""
    @State private var memoDate = Date()

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Button(action: { dismiss() }) {
                    Image(systemName: "xmark")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(.gray.opacity(0.6))
                }

                Spacer()

                Text("メモを追加")
                    .font(.system(size: 18, weight: .semibold))
                    .tracking(0.5)

                Spacer()

                Button(action: { saveMemo() }) {
                    Text("保存")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(canSave ? .blue : .gray.opacity(0.4))
                }
                .disabled(!canSave)
            }
            .padding()
            .background(Color.white)
            .overlay(
                Rectangle()
                    .frame(height: 1)
                    .foregroundColor(Color.gray.opacity(0.1)),
                alignment: .bottom
            )

            ScrollView {
                VStack(spacing: 20) {
                    StylishDatePicker(selectedDate: $memoDate, label: "日付")

                    StylishTextEditor(
                        label: "内容",
                        text: $content,
                        placeholder: "メモを入力...",
                        minHeight: 200
                    )
                }
                .padding(20)
            }
        }
        .background(Color.white)
    }

    private var canSave: Bool {
        !content.isEmpty
    }

    private func saveMemo() {
        _ = memoRepository.createMemo(content: content, memoDate: memoDate, rule: rule)
        dismiss()
    }
}
