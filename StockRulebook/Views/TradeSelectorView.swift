//
//  TradeSelectorView.swift
//  StockRulebook
//
//  Created by ThothChildren on 2025/10/25.
//

import SwiftUI

struct TradeSelectorView: View {
    @Environment(\.dismiss) var dismiss
    @StateObject private var tradeRepository = TradeRepository()

    let rule: RulePolicy

    @State private var trades: [Trade] = []
    @State private var selectedTrades: Set<Trade> = []

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Button(action: { dismiss() }) {
                    Image(systemName: "xmark")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(.gray.opacity(0.6))
                }

                Spacer()

                Text(NSLocalizedString("取引を選択", comment: ""))
                    .font(.system(size: 18, weight: .semibold))
                    .tracking(0.5)

                Spacer()

                Button(action: { linkTrades() }) {
                    Text(NSLocalizedString("リンク", comment: ""))
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(selectedTrades.isEmpty ? .gray.opacity(0.4) : .blue)
                }
                .disabled(selectedTrades.isEmpty)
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
                LazyVStack(spacing: 12) {
                    ForEach(trades, id: \.id) { trade in
                        SelectableTradeCard(
                            trade: trade,
                            isSelected: selectedTrades.contains(trade),
                            onToggle: {
                                if selectedTrades.contains(trade) {
                                    selectedTrades.remove(trade)
                                } else {
                                    selectedTrades.insert(trade)
                                }
                            }
                        )
                    }
                }
                .padding(20)
            }
        }
        .background(Color.white)
        .onAppear {
            trades = tradeRepository.fetchAllTrades()
        }
    }

    private func linkTrades() {
        var currentRules = rule.trades?.allObjects as? [Trade] ?? []
        for trade in selectedTrades {
            if !currentRules.contains(where: { $0.id == trade.id }) {
                var tradeRules = trade.appliedRules?.allObjects as? [RulePolicy] ?? []
                tradeRules.append(rule)
                trade.appliedRules = NSSet(array: tradeRules)
                tradeRepository.updateTrade(trade)
            }
        }
        dismiss()
    }
}

struct SelectableTradeCard: View {
    let trade: Trade
    let isSelected: Bool
    let onToggle: () -> Void

    var body: some View {
        Button(action: onToggle) {
            HStack(spacing: 0) {
                Rectangle()
                    .fill(trade.tradeType == TradeType.buy.rawValue ? Color.blue.opacity(0.7) : Color.red.opacity(0.7))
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
                        Text(NSLocalizedString(trade.tradeType ?? "", comment: ""))
                            .font(.system(size: 13, weight: .medium))
                            .tracking(0.3)
                            .foregroundColor(trade.tradeType == TradeType.buy.rawValue ? .blue.opacity(0.8) : .red.opacity(0.8))

                        if let amount = trade.amount as Decimal? {
                            Text("¥\(formatNumber(amount))")
                                .font(.system(size: 15, weight: .bold))
                                .tracking(0.3)
                                .foregroundColor(.black)
                        }
                    }

                    Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                        .font(.system(size: 24))
                        .foregroundColor(isSelected ? .blue : .gray.opacity(0.3))
                        .padding(.leading, 8)
                }
                .padding(14)
            }
            .background(isSelected ? Color.blue.opacity(0.05) : Color.white)
            .cornerRadius(10)
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(isSelected ? Color.blue.opacity(0.3) : Color.gray.opacity(0.15), lineWidth: 1.5)
            )
        }
        .buttonStyle(PlainButtonStyle())
    }

    private func formatNumber(_ number: Decimal) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = ","
        return formatter.string(from: NSDecimalNumber(decimal: number)) ?? "0"
    }
}
