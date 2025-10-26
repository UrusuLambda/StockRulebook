//
//  AddSaleInfoView.swift
//  StockRulebook
//
//  Created by ThothChildren on 2025/10/25.
//

import SwiftUI

struct AddSaleInfoView: View {
    @Environment(\.dismiss) var dismiss
    @StateObject private var tradeRepository = TradeRepository()

    let trade: Trade

    @State private var saleDate = Date()
    @State private var saleQuantity = ""
    @State private var salePrice = ""

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Button(action: { dismiss() }) {
                    Image(systemName: "xmark")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(.gray.opacity(0.6))
                }

                Spacer()

                Text(NSLocalizedString("売却情報", comment: ""))
                    .font(.system(size: 18, weight: .semibold))
                    .tracking(0.5)

                Spacer()

                Button(action: { saveSaleInfo() }) {
                    Text(NSLocalizedString("保存", comment: ""))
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
                VStack(spacing: 24) {
                    Image(systemName: "yensign.circle.fill")
                        .font(.system(size: 56, weight: .thin))
                        .foregroundColor(.red.opacity(0.3))
                        .padding(.top, 8)

                    VStack(spacing: 20) {
                        StylishDatePicker(selectedDate: $saleDate, label: NSLocalizedString("売却日", comment: ""))

                        HStack(spacing: 12) {
                            StylishTextField(
                                label: NSLocalizedString("売却数量", comment: ""),
                                text: $saleQuantity,
                                placeholder: "\(trade.quantity)",
                                keyboardType: .numberPad
                            )

                            StylishTextField(
                                label: NSLocalizedString("売却単価", comment: ""),
                                text: $salePrice,
                                placeholder: "1200",
                                keyboardType: .decimalPad
                            )
                        }

                        // Preview profit/loss
                        if let buyAmount = trade.amount as Decimal?,
                           let saleQty = Int32(saleQuantity),
                           let salePrc = Decimal(string: salePrice) {
                            let saleAmount = salePrc * Decimal(saleQty)
                            let profitLoss = trade.isShortSale ? (buyAmount - saleAmount) : (saleAmount - buyAmount)

                            VStack(spacing: 12) {
                                Rectangle()
                                    .fill(Color.gray.opacity(0.1))
                                    .frame(height: 1)
                                    .padding(.vertical, 8)

                                HStack {
                                    Text(NSLocalizedString("予想損益", comment: ""))
                                        .font(.system(size: 15, weight: .medium))
                                        .tracking(0.3)
                                        .foregroundColor(.gray.opacity(0.7))

                                    Spacer()

                                    Text("\(profitLoss >= 0 ? "+" : "")¥\(formatNumber(abs(profitLoss)))")
                                        .font(.system(size: 22, weight: .bold))
                                        .tracking(0.5)
                                        .foregroundColor(profitLoss >= 0 ? .green.opacity(0.9) : .red.opacity(0.9))
                                }
                                .padding()
                                .background(
                                    LinearGradient(
                                        colors: profitLoss >= 0 ?
                                            [Color.green.opacity(0.05), Color.green.opacity(0.08)] :
                                            [Color.red.opacity(0.05), Color.red.opacity(0.08)],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .cornerRadius(12)
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 40)
                }
            }
        }
        .background(Color.white)
        .onAppear {
            loadDefaultValues()
        }
    }

    private var canSave: Bool {
        !saleQuantity.isEmpty && !salePrice.isEmpty
    }

    private func loadDefaultValues() {
        saleQuantity = "\(trade.quantity)"
    }

    private func saveSaleInfo() {
        trade.saleDate = saleDate

        if let saleQty = Int32(saleQuantity), let salePrc = Decimal(string: salePrice) {
            trade.saleQuantity = saleQty
            trade.salePrice = NSDecimalNumber(decimal: salePrc)
            trade.saleAmount = NSDecimalNumber(decimal: salePrc * Decimal(saleQty))
        }

        tradeRepository.updateTrade(trade)
        dismiss()
    }

    private func formatNumber(_ number: Decimal) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = ","
        return formatter.string(from: NSDecimalNumber(decimal: number)) ?? "0"
    }
}
