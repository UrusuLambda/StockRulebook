//
//  TradesView.swift
//  StockRulebook
//
//  Created by ThothChildren on 2025/10/25.
//

import SwiftUI

struct TradesView: View {
    @StateObject private var tradeRepository = TradeRepository()
    @State private var trades: [Trade] = []
    @State private var showAddTrade = false

    var body: some View {
        ZStack {
            if trades.isEmpty {
                VStack(spacing: 20) {
                    Spacer()

                    Image(systemName: "yensign.circle")
                        .font(.system(size: 56))
                        .foregroundColor(.gray.opacity(0.25))

                    Text(NSLocalizedString("取引記録がありません", comment: ""))
                        .font(.system(size: 17, weight: .medium))
                        .foregroundColor(.gray.opacity(0.6))

                    Spacer()
                }
            } else {
                ScrollView {
                    LazyVStack(spacing: 14) {
                        ForEach(trades, id: \.id) { trade in
                            StylishTradeCard(trade: trade)
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                    .padding(.bottom, 100)
                }
            }

            VStack {
                Spacer()
                HStack {
                    Spacer()
                    Button(action: {
                        showAddTrade = true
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
        .background(Color.white)
        .onAppear {
            refreshTrades()
        }
        .fullScreenCover(isPresented: $showAddTrade) {
            AddTradeView(preselectedRule: nil)
                .onDisappear {
                    refreshTrades()
                }
        }
    }

    private func refreshTrades() {
        trades = tradeRepository.fetchAllTrades()
    }
}

struct StylishTradeCard: View {
    let trade: Trade

    // Trade type constants
    private let tradeTypeBuy = TradeType.buy.rawValue
    private let tradeTypeSell = TradeType.sell.rawValue
    private let tradeTypeProfitLoss = TradeType.profitLoss.rawValue

    private var displayType: String {
        if trade.saleDate != nil || (trade.saleAmount as Decimal? ?? 0) > 0 {
            return NSLocalizedString("損益", comment: "")
        }
        return trade.tradeType ?? ""
    }

    private var displayColor: Color {
        if trade.saleDate != nil || (trade.saleAmount as Decimal? ?? 0) > 0 {
            return Color.green
        }
        return trade.tradeType == tradeTypeBuy ? Color.blue : Color.red
    }

    var body: some View {
        HStack(spacing: 0) {
            Rectangle()
                .fill(displayColor)
                .frame(width: 4)

            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(trade.stockName ?? "")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundColor(.black)

                        if let code = trade.stockCode {
                            Text(code)
                                .font(.system(size: 13))
                                .foregroundColor(.gray.opacity(0.6))
                        }
                    }

                    Spacer()

                    VStack(alignment: .trailing, spacing: 4) {
                        Text(displayType)
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundColor(displayColor)

                        if let amount = trade.amount as Decimal? {
                            Text("¥\(formatNumber(amount))")
                                .font(.system(size: 16, weight: .bold))
                                .foregroundColor(.black)
                        }
                    }
                }

                Divider()
                    .padding(.vertical, 4)

                HStack {
                    if let date = trade.tradeDate {
                        HStack(spacing: 4) {
                            Image(systemName: "calendar")
                                .font(.system(size: 11))
                                .foregroundColor(.gray.opacity(0.5))
                            Text(date.formatted(date: .abbreviated, time: .omitted))
                                .font(.system(size: 12))
                                .foregroundColor(.gray.opacity(0.7))
                        }
                    }

                    Spacer()

                    if trade.quantity > 0 {
                        Text("\(trade.quantity)" + NSLocalizedString("株", comment: ""))
                            .font(.system(size: 12))
                            .foregroundColor(.gray.opacity(0.7))
                    }
                }
            }
            .padding(16)
        }
        .background(Color.white)
        .cornerRadius(10)
        .shadow(color: Color.black.opacity(0.04), radius: 8, x: 0, y: 2)
    }

    private func formatNumber(_ number: Decimal) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = ","
        return formatter.string(from: NSDecimalNumber(decimal: number)) ?? "0"
    }
}
