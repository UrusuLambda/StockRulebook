//
//  AddTradeView.swift
//  StockRulebook
//
//  Created by ThothChildren on 2025/10/25.
//

import SwiftUI

struct AddTradeView: View {
    @Environment(\.dismiss) var dismiss
    @StateObject private var tradeRepository = TradeRepository()
    @StateObject private var ruleRepository = RulePolicyRepository()

    var preselectedRule: RulePolicy?

    @State private var stockName = ""
    @State private var stockCode = ""
    @State private var tradeType = "投資結果"
    @State private var quantity = ""
    @State private var price = ""
    @State private var calculatedAmount: Decimal = 0
    @State private var tradeDate = Date()
    @State private var memo = ""
    @State private var selectedRules: Set<RulePolicy> = []
    @State private var selectedTags: Set<String> = []
    @State private var showRuleSelector = false
    @State private var showTagInput = false
    @State private var newTag = ""
    @State private var inputMode = "詳細入力"
    @State private var directAmount = ""
    @State private var purchaseAmount = ""
    @State private var saleAmount = ""
    @State private var isShortSale = false

    let tradeTypes = ["投資結果", "購入", "売却"]
    let inputModes = ["詳細入力", "差分入力"]

    var body: some View {
        ZStack {
            Color.white.ignoresSafeArea()

            VStack(spacing: 0) {
                HStack {
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark")
                            .font(.system(size: 18, weight: .medium))
                            .foregroundColor(.gray.opacity(0.6))
                    }

                    Spacer()

                    Text("取引を記録")
                        .font(.system(size: 18, weight: .semibold))
                        .tracking(0.5)

                    Spacer()

                    Button(action: { saveTrade() }) {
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
                    VStack(spacing: 24) {
                        Image(systemName: "chart.bar.doc.horizontal")
                            .font(.system(size: 56, weight: .thin))
                            .foregroundColor(.blue.opacity(0.3))
                            .padding(.top, 20)

                        VStack(spacing: 20) {
                            StylishTextField(
                                label: "銘柄名",
                                text: $stockName,
                                placeholder: "例: トヨタ自動車"
                            )

                            StylishTextField(
                                label: "銘柄コード（任意）",
                                text: $stockCode,
                                placeholder: "例: 7203",
                                keyboardType: .numberPad
                            )

                            VStack(alignment: .leading, spacing: 10) {
                                Text("取引種別")
                                    .font(.system(size: 13, weight: .medium))
                                    .foregroundColor(.gray.opacity(0.7))
                                    .tracking(0.5)

                                HStack(spacing: 8) {
                                    ForEach(tradeTypes, id: \.self) { type in
                                        Button(action: {
                                            tradeType = type
                                        }) {
                                            Text(type)
                                                .font(.system(size: 14, weight: .medium))
                                                .foregroundColor(tradeType == type ? .white : .gray.opacity(0.7))
                                                .tracking(0.3)
                                                .frame(maxWidth: .infinity)
                                                .padding(.vertical, 12)
                                                .background(
                                                    tradeType == type ?
                                                    LinearGradient(
                                                        colors: [Color.blue, Color.blue.opacity(0.8)],
                                                        startPoint: .leading,
                                                        endPoint: .trailing
                                                    ) :
                                                    LinearGradient(
                                                        colors: [Color.gray.opacity(0.05), Color.gray.opacity(0.05)],
                                                        startPoint: .leading,
                                                        endPoint: .trailing
                                                    )
                                                )
                                                .cornerRadius(10)
                                        }
                                    }
                                }
                            }

                            if tradeType == "投資結果" {
                                VStack(alignment: .leading, spacing: 16) {
                                    HStack {
                                        Text("空売り")
                                            .font(.system(size: 15, weight: .medium))
                                            .foregroundColor(.black.opacity(0.8))
                                            .tracking(0.3)

                                        Spacer()

                                        Toggle("", isOn: $isShortSale)
                                            .labelsHidden()
                                    }
                                    .padding()
                                    .background(Color.gray.opacity(0.04))
                                    .cornerRadius(10)

                                    VStack(alignment: .leading, spacing: 10) {
                                        Text("入力方法")
                                            .font(.system(size: 13, weight: .medium))
                                            .foregroundColor(.gray.opacity(0.7))
                                            .tracking(0.5)

                                        HStack(spacing: 12) {
                                            ForEach(inputModes, id: \.self) { mode in
                                                Button(action: {
                                                    inputMode = mode
                                                }) {
                                                    Text(mode)
                                                        .font(.system(size: 15, weight: .medium))
                                                        .foregroundColor(inputMode == mode ? .white : .gray.opacity(0.7))
                                                        .tracking(0.3)
                                                        .frame(maxWidth: .infinity)
                                                        .padding(.vertical, 12)
                                                        .background(
                                                            inputMode == mode ?
                                                            LinearGradient(
                                                                colors: [Color.purple, Color.purple.opacity(0.8)],
                                                                startPoint: .leading,
                                                                endPoint: .trailing
                                                            ) :
                                                            LinearGradient(
                                                                colors: [Color.gray.opacity(0.05), Color.gray.opacity(0.05)],
                                                                startPoint: .leading,
                                                                endPoint: .trailing
                                                            )
                                                        )
                                                        .cornerRadius(10)
                                                }
                                            }
                                        }
                                    }
                                }
                            }

                            // 投資結果 + 詳細入力の場合：購入金額と売却金額
                            if tradeType == "投資結果" && inputMode == "詳細入力" {
                                HStack(spacing: 12) {
                                    StylishTextField(
                                        label: "購入金額",
                                        text: $purchaseAmount,
                                        placeholder: "100000",
                                        keyboardType: .numberPad
                                    )

                                    StylishTextField(
                                        label: "売却金額",
                                        text: $saleAmount,
                                        placeholder: "120000",
                                        keyboardType: .numberPad
                                    )
                                }

                                // 損益表示
                                if let purchase = Decimal(string: purchaseAmount),
                                   let sale = Decimal(string: saleAmount) {
                                    let profitLoss = isShortSale ? (purchase - sale) : (sale - purchase)
                                    VStack(alignment: .leading, spacing: 10) {
                                        Text("損益")
                                            .font(.system(size: 13, weight: .medium))
                                            .foregroundColor(.gray.opacity(0.7))
                                            .tracking(0.5)

                                        HStack {
                                            Text("¥")
                                                .font(.system(size: 20, weight: .medium))
                                                .foregroundColor(profitLoss >= 0 ? .green.opacity(0.7) : .red.opacity(0.7))

                                            Text("\(profitLoss >= 0 ? "+" : "")\(formatNumber(profitLoss))")
                                                .font(.system(size: 28, weight: .bold))
                                                .foregroundColor(profitLoss >= 0 ? .green.opacity(0.9) : .red.opacity(0.9))
                                                .tracking(0.5)
                                        }
                                        .frame(maxWidth: .infinity, alignment: .leading)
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
                                        .cornerRadius(10)
                                    }
                                }
                            }

                            // 投資結果 + 差分入力の場合：合計金額のみ
                            if tradeType == "投資結果" && inputMode == "差分入力" {
                                StylishTextField(
                                    label: "損益金額",
                                    text: $directAmount,
                                    placeholder: "20000",
                                    keyboardType: .numberPad
                                )
                            }

                            // 購入・売却の場合：数量と単価
                            if tradeType == "購入" || tradeType == "売却" {
                                HStack(spacing: 12) {
                                    StylishTextField(
                                        label: "数量",
                                        text: $quantity,
                                        placeholder: "100",
                                        keyboardType: .numberPad
                                    )
                                    .onChange(of: quantity) { _ in
                                        calculateAmount()
                                    }

                                    StylishTextField(
                                        label: "単価",
                                        text: $price,
                                        placeholder: "1000",
                                        keyboardType: .decimalPad
                                    )
                                    .onChange(of: price) { _ in
                                        calculateAmount()
                                    }
                                }

                                VStack(alignment: .leading, spacing: 10) {
                                    Text("合計金額")
                                        .font(.system(size: 13, weight: .medium))
                                        .foregroundColor(.gray.opacity(0.7))
                                        .tracking(0.5)

                                    HStack {
                                        Text("¥")
                                            .font(.system(size: 20, weight: .medium))
                                            .foregroundColor(.gray.opacity(0.5))

                                        Text(formatNumber(calculatedAmount))
                                            .font(.system(size: 28, weight: .bold))
                                            .foregroundColor(.black)
                                            .tracking(0.5)
                                    }
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .padding()
                                    .background(
                                        LinearGradient(
                                            colors: [Color.blue.opacity(0.05), Color.purple.opacity(0.05)],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .cornerRadius(10)
                                }
                            }

                            StylishDatePicker(selectedDate: $tradeDate, label: "取引日")

                            VStack(alignment: .leading, spacing: 10) {
                                Text("適用ルール（任意）")
                                    .font(.system(size: 13, weight: .medium))
                                    .foregroundColor(.gray.opacity(0.7))
                                    .tracking(0.5)

                                if selectedRules.isEmpty {
                                    Button(action: { showRuleSelector = true }) {
                                        HStack {
                                            Image(systemName: "plus.circle")
                                                .foregroundColor(.blue.opacity(0.7))
                                            Text("ルールを選択")
                                                .font(.system(size: 15, weight: .medium))
                                                .foregroundColor(.blue.opacity(0.7))
                                                .tracking(0.3)
                                        }
                                        .frame(maxWidth: .infinity)
                                        .padding()
                                        .background(Color.blue.opacity(0.04))
                                        .cornerRadius(10)
                                    }
                                } else {
                                    VStack(spacing: 8) {
                                        ForEach(Array(selectedRules), id: \.id) { rule in
                                            HStack {
                                                Text(rule.title ?? "")
                                                    .font(.system(size: 14, weight: .medium))
                                                    .foregroundColor(.black)
                                                    .tracking(0.3)

                                                Spacer()

                                                Button(action: { selectedRules.remove(rule) }) {
                                                    Image(systemName: "xmark.circle.fill")
                                                        .foregroundColor(.gray.opacity(0.4))
                                                }
                                            }
                                            .padding(12)
                                            .background(Color.blue.opacity(0.05))
                                            .cornerRadius(8)
                                        }

                                        Button(action: { showRuleSelector = true }) {
                                            HStack {
                                                Image(systemName: "plus.circle")
                                                    .foregroundColor(.blue.opacity(0.7))
                                                Text("追加")
                                                    .font(.system(size: 14, weight: .medium))
                                                    .foregroundColor(.blue.opacity(0.7))
                                                    .tracking(0.3)
                                            }
                                            .frame(maxWidth: .infinity)
                                            .padding(10)
                                            .background(Color.blue.opacity(0.04))
                                            .cornerRadius(8)
                                        }
                                    }
                                }
                            }

                            VStack(alignment: .leading, spacing: 10) {
                                Text("タグ（任意）")
                                    .font(.system(size: 13, weight: .medium))
                                    .foregroundColor(.gray.opacity(0.7))
                                    .tracking(0.5)

                                FlowLayout(spacing: 8) {
                                    ForEach(Array(selectedTags), id: \.self) { tag in
                                        TagChip(tag: tag) {
                                            selectedTags.remove(tag)
                                        }
                                    }

                                    Button(action: { showTagInput = true }) {
                                        HStack(spacing: 4) {
                                            Image(systemName: "plus")
                                                .font(.system(size: 12))
                                            Text("タグを追加")
                                                .font(.system(size: 13))
                                        }
                                        .foregroundColor(.blue.opacity(0.7))
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 6)
                                        .background(Color.blue.opacity(0.05))
                                        .cornerRadius(16)
                                    }
                                }
                            }

                            StylishTextEditor(
                                label: "メモ（任意）",
                                text: $memo,
                                placeholder: "取引に関するメモを入力...",
                                minHeight: 100
                            )
                        }
                        .padding(.horizontal, 20)
                        .padding(.bottom, 40)
                    }
                }
            }
        }
        .onAppear {
            if let rule = preselectedRule {
                selectedRules.insert(rule)
            }
        }
        .fullScreenCover(isPresented: $showRuleSelector) {
            RuleSelectorView(selectedRules: $selectedRules)
        }
        .alert("タグを追加", isPresented: $showTagInput) {
            TextField("タグ名", text: $newTag)
            Button("キャンセル", role: .cancel) {}
            Button("追加") {
                if !newTag.isEmpty {
                    selectedTags.insert(newTag)
                    newTag = ""
                }
            }
        }
    }

    private var canSave: Bool {
        if tradeType == "投資結果" {
            if inputMode == "詳細入力" {
                return !stockName.isEmpty && !purchaseAmount.isEmpty && !saleAmount.isEmpty
            } else {
                return !stockName.isEmpty && !directAmount.isEmpty
            }
        } else {
            return !stockName.isEmpty && !quantity.isEmpty && !price.isEmpty
        }
    }

    private func calculateAmount() {
        guard let qty = Int32(quantity), let prc = Decimal(string: price) else {
            calculatedAmount = 0
            return
        }
        calculatedAmount = prc * Decimal(qty)
    }

    private func saveTrade() {
        if tradeType == "投資結果" {
            if inputMode == "詳細入力" {
                // 投資結果 + 詳細入力：購入金額と売却金額を保存
                guard let purchase = Decimal(string: purchaseAmount),
                      let sale = Decimal(string: saleAmount) else { return }

                let trade = tradeRepository.createTrade(
                    stockName: stockName,
                    stockCode: stockCode.isEmpty ? nil : stockCode,
                    tradeType: "購入",
                    amount: purchase,
                    quantity: 0,
                    price: 0,
                    tradeDate: tradeDate,
                    memo: memo.isEmpty ? nil : memo,
                    appliedRules: Array(selectedRules)
                )

                // 売却情報を設定
                trade.saleDate = tradeDate
                trade.saleAmount = NSDecimalNumber(decimal: sale)
                trade.saleQuantity = 0
                trade.salePrice = 0
                trade.isShortSale = isShortSale
                tradeRepository.updateTrade(trade)
            } else {
                // 投資結果 + 差分入力：損益のみ
                guard let amountDecimal = Decimal(string: directAmount) else { return }

                _ = tradeRepository.createTrade(
                    stockName: stockName,
                    stockCode: stockCode.isEmpty ? nil : stockCode,
                    tradeType: "購入",
                    amount: amountDecimal,
                    quantity: 0,
                    price: 0,
                    tradeDate: tradeDate,
                    memo: memo.isEmpty ? nil : memo,
                    appliedRules: Array(selectedRules)
                )
            }
        } else {
            // 購入・売却
            guard let quantityInt = Int32(quantity),
                  let priceDecimal = Decimal(string: price) else { return }

            _ = tradeRepository.createTrade(
                stockName: stockName,
                stockCode: stockCode.isEmpty ? nil : stockCode,
                tradeType: tradeType,
                amount: calculatedAmount,
                quantity: quantityInt,
                price: priceDecimal,
                tradeDate: tradeDate,
                memo: memo.isEmpty ? nil : memo,
                appliedRules: Array(selectedRules)
            )
        }

        dismiss()
    }

    private func formatNumber(_ number: Decimal) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = ","
        return formatter.string(from: NSDecimalNumber(decimal: number)) ?? "0"
    }
}

struct TagChip: View {
    let tag: String
    let onRemove: () -> Void

    var body: some View {
        HStack(spacing: 6) {
            Text(tag)
                .font(.system(size: 13, weight: .medium))
                .foregroundColor(.blue.opacity(0.8))
                .tracking(0.2)

            Button(action: onRemove) {
                Image(systemName: "xmark")
                    .font(.system(size: 10, weight: .bold))
                    .foregroundColor(.blue.opacity(0.6))
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 6)
        .background(Color.blue.opacity(0.1))
        .cornerRadius(16)
    }
}

struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let result = FlowResult(in: proposal.replacingUnspecifiedDimensions().width, subviews: subviews, spacing: spacing)
        return result.size
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let result = FlowResult(in: bounds.width, subviews: subviews, spacing: spacing)
        for (index, subview) in subviews.enumerated() {
            subview.place(at: CGPoint(x: bounds.minX + result.frames[index].minX, y: bounds.minY + result.frames[index].minY), proposal: .unspecified)
        }
    }

    struct FlowResult {
        var frames: [CGRect] = []
        var size: CGSize = .zero

        init(in maxWidth: CGFloat, subviews: Subviews, spacing: CGFloat) {
            var currentX: CGFloat = 0
            var currentY: CGFloat = 0
            var lineHeight: CGFloat = 0

            for subview in subviews {
                let size = subview.sizeThatFits(.unspecified)

                if currentX + size.width > maxWidth && currentX > 0 {
                    currentX = 0
                    currentY += lineHeight + spacing
                    lineHeight = 0
                }

                frames.append(CGRect(origin: CGPoint(x: currentX, y: currentY), size: size))
                lineHeight = max(lineHeight, size.height)
                currentX += size.width + spacing
            }

            self.size = CGSize(width: maxWidth, height: currentY + lineHeight)
        }
    }
}
