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
    @StateObject private var interstitialAd = Interstitial()

    var preselectedRule: RulePolicy?

    @State private var stockName = ""
    @State private var stockCode = ""
    @State private var tradeType = TradeType.profitLoss.rawValue
    @State private var quantity = ""
    @State private var price = ""
    @State private var calculatedAmount: Decimal = 0
    @State private var tradeDate = Date()
    @State private var memo = ""
    @State private var selectedRules: Set<RulePolicy> = []
    @State private var violatedRules: Set<RulePolicy> = []
    @State private var selectedTags: Set<String> = []
    @State private var showRuleSelector = false
    @State private var showViolationSelector = false
    @State private var showTagInput = false
    @State private var newTag = ""
    @State private var inputMode = InputMode.differential.rawValue
    @State private var directAmount = ""
    @State private var purchaseAmount = ""
    @State private var saleAmount = ""
    @State private var isShortSale = false
    @State private var allRulesForChecklist: [RulePolicy] = []
    @State private var checkedRules: Set<UUID> = []
    @State private var selectedCategory = CategoryFilter.all.rawValue

    // Input mode constants
    struct InputMode {
        let rawValue: String

        var localizedName: String {
            NSLocalizedString(rawValue, comment: "Input mode: \(rawValue)")
        }

        static let detailed = InputMode(rawValue: "詳細入力")
        static let differential = InputMode(rawValue: "差分入力")

        static let allModes = [detailed, differential]
    }

    // Category filter constants
    struct CategoryFilter {
        let rawValue: String

        var localizedName: String {
            NSLocalizedString(rawValue, comment: "Category filter: \(rawValue)")
        }

        static let all = CategoryFilter(rawValue: "全て")
        static let entry = CategoryFilter(rawValue: "エントリー")
        static let profitTaking = CategoryFilter(rawValue: "利確")
        static let stopLoss = CategoryFilter(rawValue: "損切り")
        static let positionSizing = CategoryFilter(rawValue: "ポジションサイジング")
        static let mental = CategoryFilter(rawValue: "メンタル")
        static let other = CategoryFilter(rawValue: "その他")

        static let allCategories = [all, entry, profitTaking, stopLoss, positionSizing, mental, other]
    }

    var tradeTypes: [String] {
        TradeType.allTypes.map { $0.rawValue }
    }

    var inputModes: [String] {
        InputMode.allModes.map { $0.rawValue }
    }

    var categories: [String] {
        CategoryFilter.allCategories.map { $0.rawValue }
    }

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

                    Text(NSLocalizedString("取引を記録", comment: ""))
                        .font(.system(size: 18, weight: .semibold))
                        .tracking(0.5)

                    Spacer()

                    Button(action: { saveTrade() }) {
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
                        Image(systemName: "chart.bar.doc.horizontal")
                            .font(.system(size: 56, weight: .thin))
                            .foregroundColor(.blue.opacity(0.3))
                            .padding(.top, 20)

                        VStack(spacing: 20) {
                            StylishTextField(
                                label: NSLocalizedString("銘柄名", comment: ""),
                                text: $stockName,
                                placeholder: NSLocalizedString("例: トヨタ自動車", comment: "")
                            )

                            StylishTextField(
                                label: NSLocalizedString("銘柄コード（任意）", comment: ""),
                                text: $stockCode,
                                placeholder: NSLocalizedString("例: 7203", comment: ""),
                                keyboardType: .numberPad
                            )

                            VStack(alignment: .leading, spacing: 10) {
                                Text(NSLocalizedString("取引種別", comment: ""))
                                    .font(.system(size: 13, weight: .medium))
                                    .foregroundColor(.gray.opacity(0.7))
                                    .tracking(0.5)

                                HStack(spacing: 8) {
                                    ForEach(tradeTypes, id: \.self) { type in
                                        Button(action: {
                                            tradeType = type
                                        }) {
                                            Text(NSLocalizedString(type, comment: "Trade type: \(type)"))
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

                            if tradeType == TradeType.profitLoss.rawValue {
                                VStack(alignment: .leading, spacing: 16) {
                                    HStack {
                                        Text(NSLocalizedString("空売り", comment: ""))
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
                                        Text(NSLocalizedString("入力方法", comment: ""))
                                            .font(.system(size: 13, weight: .medium))
                                            .foregroundColor(.gray.opacity(0.7))
                                            .tracking(0.5)

                                        HStack(spacing: 12) {
                                            ForEach(inputModes, id: \.self) { mode in
                                                Button(action: {
                                                    inputMode = mode
                                                }) {
                                                    Text(NSLocalizedString(mode, comment: "Input mode: \(mode)"))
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

                            // 損益 + 詳細入力の場合：購入金額と売却金額
                            if tradeType == TradeType.profitLoss.rawValue && inputMode == InputMode.detailed.rawValue {
                                HStack(spacing: 12) {
                                    StylishTextField(
                                        label: NSLocalizedString("購入金額", comment: ""),
                                        text: $purchaseAmount,
                                        placeholder: "100000",
                                        keyboardType: .numberPad
                                    )

                                    StylishTextField(
                                        label: NSLocalizedString("売却金額", comment: ""),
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
                                        Text(NSLocalizedString("損益", comment: ""))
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

                            // 損益 + 差分入力の場合：合計金額のみ
                            if tradeType == TradeType.profitLoss.rawValue && inputMode == InputMode.differential.rawValue {
                                StylishTextField(
                                    label: NSLocalizedString("損益金額", comment: ""),
                                    text: $directAmount,
                                    placeholder: "20000",
                                    keyboardType: .numberPad
                                )
                            }

                            // 購入・売却の場合：数量と単価
                            if tradeType == TradeType.buy.rawValue || tradeType == TradeType.sell.rawValue {
                                HStack(spacing: 12) {
                                    StylishTextField(
                                        label: NSLocalizedString("数量", comment: ""),
                                        text: $quantity,
                                        placeholder: "100",
                                        keyboardType: .numberPad
                                    )
                                    .onChange(of: quantity) { _ in
                                        calculateAmount()
                                    }

                                    StylishTextField(
                                        label: NSLocalizedString("単価", comment: ""),
                                        text: $price,
                                        placeholder: "1000",
                                        keyboardType: .decimalPad
                                    )
                                    .onChange(of: price) { _ in
                                        calculateAmount()
                                    }
                                }

                                VStack(alignment: .leading, spacing: 10) {
                                    Text(NSLocalizedString("合計金額", comment: ""))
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

                            StylishDatePicker(selectedDate: $tradeDate, label: NSLocalizedString("取引日", comment: ""))

                            VStack(alignment: .leading, spacing: 10) {
                                Text(NSLocalizedString("適用ルール（任意）", comment: ""))
                                    .font(.system(size: 13, weight: .medium))
                                    .foregroundColor(.gray.opacity(0.7))
                                    .tracking(0.5)

                                if selectedRules.isEmpty {
                                    Button(action: { showRuleSelector = true }) {
                                        HStack {
                                            Image(systemName: "plus.circle")
                                                .foregroundColor(.blue.opacity(0.7))
                                            Text(NSLocalizedString("ルールを選択", comment: ""))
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
                                                Text(NSLocalizedString("追加", comment: ""))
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

                            // Rule Checklist for Purchase
                            if tradeType == TradeType.buy.rawValue {
                                VStack(alignment: .leading, spacing: 12) {
                                    HStack {
                                        Text(NSLocalizedString("ルールチェック", comment: ""))
                                            .font(.system(size: 13, weight: .medium))
                                            .foregroundColor(.gray.opacity(0.7))
                                            .tracking(0.5)

                                        Spacer()

                                        Button(action: checkAllRules) {
                                            Text(NSLocalizedString("全部OK", comment: ""))
                                                .font(.system(size: 13, weight: .medium))
                                                .foregroundColor(.blue.opacity(0.7))
                                        }
                                    }

                                    // Category Filter
                                    ScrollView(.horizontal, showsIndicators: false) {
                                        HStack(spacing: 8) {
                                            ForEach(categories, id: \.self) { category in
                                                Button(action: {
                                                    selectedCategory = category
                                                }) {
                                                    Text(NSLocalizedString(category, comment: "Category filter: \(category)"))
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

                                    // Rules Checklist
                                    VStack(spacing: 8) {
                                        ForEach(filteredRules, id: \.id) { rule in
                                            Button(action: {
                                                toggleRuleCheck(rule)
                                            }) {
                                                HStack(spacing: 12) {
                                                    Image(systemName: checkedRules.contains(rule.id!) ? "checkmark.circle.fill" : "circle")
                                                        .font(.system(size: 20))
                                                        .foregroundColor(checkedRules.contains(rule.id!) ? .green : .gray.opacity(0.3))

                                                    VStack(alignment: .leading, spacing: 4) {
                                                        Text(rule.title ?? "")
                                                            .font(.system(size: 14, weight: .medium))
                                                            .foregroundColor(.black)
                                                            .tracking(0.3)

                                                        if let category = rule.category {
                                                            Text(NSLocalizedString(category, comment: ""))
                                                                .font(.system(size: 11, weight: .medium))
                                                                .foregroundColor(.gray.opacity(0.6))
                                                        }
                                                    }

                                                    Spacer()
                                                }
                                                .padding(12)
                                                .background(Color.white)
                                                .overlay(
                                                    RoundedRectangle(cornerRadius: 8)
                                                        .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                                                )
                                                .cornerRadius(8)
                                            }
                                            .buttonStyle(PlainButtonStyle())
                                        }
                                    }
                                }
                            }

                            // Violation Section
                            if !violatedRules.isEmpty {
                                VStack(alignment: .leading, spacing: 10) {
                                    Text(NSLocalizedString("違反ルール", comment: ""))
                                        .font(.system(size: 13, weight: .medium))
                                        .foregroundColor(.red.opacity(0.7))
                                        .tracking(0.5)

                                    VStack(spacing: 8) {
                                        ForEach(Array(violatedRules), id: \.id) { rule in
                                            HStack {
                                                Image(systemName: "exclamationmark.triangle.fill")
                                                    .font(.system(size: 14))
                                                    .foregroundColor(.red.opacity(0.7))

                                                Text(rule.title ?? "")
                                                    .font(.system(size: 14, weight: .medium))
                                                    .foregroundColor(.black)
                                                    .tracking(0.3)

                                                Spacer()

                                                Button(action: { violatedRules.remove(rule) }) {
                                                    Image(systemName: "xmark.circle.fill")
                                                        .foregroundColor(.gray.opacity(0.4))
                                                }
                                            }
                                            .padding(12)
                                            .background(Color.red.opacity(0.05))
                                            .overlay(
                                                RoundedRectangle(cornerRadius: 8)
                                                    .stroke(Color.red.opacity(0.2), lineWidth: 1)
                                            )
                                            .cornerRadius(8)
                                        }

                                        Button(action: { showViolationSelector = true }) {
                                            HStack {
                                                Image(systemName: "plus.circle")
                                                    .foregroundColor(.red.opacity(0.7))
                                                Text(NSLocalizedString("違反を追加", comment: ""))
                                                    .font(.system(size: 14, weight: .medium))
                                                    .foregroundColor(.red.opacity(0.7))
                                                    .tracking(0.3)
                                            }
                                            .frame(maxWidth: .infinity)
                                            .padding(10)
                                            .background(Color.red.opacity(0.04))
                                            .cornerRadius(8)
                                        }
                                    }
                                }
                            } else if tradeType == TradeType.buy.rawValue {
                                Button(action: { showViolationSelector = true }) {
                                    HStack {
                                        Image(systemName: "plus.circle")
                                            .foregroundColor(.red.opacity(0.7))
                                        Text(NSLocalizedString("違反ルールを追加", comment: ""))
                                            .font(.system(size: 14, weight: .medium))
                                            .foregroundColor(.red.opacity(0.7))
                                            .tracking(0.3)
                                    }
                                    .frame(maxWidth: .infinity)
                                    .padding(12)
                                    .background(Color.red.opacity(0.04))
                                    .cornerRadius(8)
                                }
                            }

                            VStack(alignment: .leading, spacing: 10) {
                                Text(NSLocalizedString("タグ（任意）", comment: ""))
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
                                            Text(NSLocalizedString("タグを追加", comment: ""))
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
                                label: NSLocalizedString("メモ（任意）", comment: ""),
                                text: $memo,
                                placeholder: NSLocalizedString("取引に関するメモを入力...", comment: ""),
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
            loadRulesForChecklist()

            // 広告をロード（プレミアムユーザーでない場合のみ）
            if !RevenueCatManager.shared.isPremium {
                interstitialAd.loadInterstitial()
            }
        }
        .fullScreenCover(isPresented: $showRuleSelector) {
            RuleSelectorView(selectedRules: $selectedRules)
        }
        .fullScreenCover(isPresented: $showViolationSelector) {
            RuleSelectorView(selectedRules: $violatedRules)
        }
        .alert(NSLocalizedString("タグを追加", comment: ""), isPresented: $showTagInput) {
            TextField(NSLocalizedString("タグ名", comment: ""), text: $newTag)
            Button(NSLocalizedString("キャンセル", comment: ""), role: .cancel) {}
            Button(NSLocalizedString("追加", comment: "")) {
                if !newTag.isEmpty {
                    selectedTags.insert(newTag)
                    newTag = ""
                }
            }
        }
    }

    private var filteredRules: [RulePolicy] {
        if selectedCategory == CategoryFilter.all.rawValue {
            return allRulesForChecklist.filter { $0.isActive }
        } else {
            return allRulesForChecklist.filter { $0.isActive && $0.category == selectedCategory }
        }
    }

    private var canSave: Bool {
        if tradeType == TradeType.profitLoss.rawValue {
            if inputMode == InputMode.detailed.rawValue {
                return !stockName.isEmpty && !purchaseAmount.isEmpty && !saleAmount.isEmpty
            } else {
                return !stockName.isEmpty && !directAmount.isEmpty
            }
        } else {
            return !stockName.isEmpty && !quantity.isEmpty && !price.isEmpty
        }
    }

    private func loadRulesForChecklist() {
        allRulesForChecklist = ruleRepository.fetchActiveRules()
    }

    private func checkAllRules() {
        for rule in filteredRules {
            if let id = rule.id {
                checkedRules.insert(id)
            }
        }
        updateViolatedRules()
    }

    private func toggleRuleCheck(_ rule: RulePolicy) {
        guard let id = rule.id else { return }
        if checkedRules.contains(id) {
            checkedRules.remove(id)
        } else {
            checkedRules.insert(id)
        }
        updateViolatedRules()
    }

    private func updateViolatedRules() {
        violatedRules = Set(allRulesForChecklist.filter { rule in
            guard let id = rule.id else { return false }
            return !checkedRules.contains(id)
        })
    }

    private func calculateAmount() {
        guard let qty = Int32(quantity), let prc = Decimal(string: price) else {
            calculatedAmount = 0
            return
        }
        calculatedAmount = prc * Decimal(qty)
    }

    private func saveTrade() {
        var trade: Trade

        if tradeType == TradeType.profitLoss.rawValue {
            if inputMode == InputMode.detailed.rawValue {
                // 損益 + 詳細入力：購入金額と売却金額を保存
                guard let purchase = Decimal(string: purchaseAmount),
                      let sale = Decimal(string: saleAmount) else { return }

                trade = tradeRepository.createTrade(
                    stockName: stockName,
                    stockCode: stockCode.isEmpty ? nil : stockCode,
                    tradeType: TradeType.profitLoss.rawValue,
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
            } else {
                // 損益 + 差分入力：損益のみ（損益額を直接記録）
                guard let amountDecimal = Decimal(string: directAmount) else { return }

                trade = tradeRepository.createTrade(
                    stockName: stockName,
                    stockCode: stockCode.isEmpty ? nil : stockCode,
                    tradeType: TradeType.profitLoss.rawValue,
                    amount: 0,
                    quantity: 0,
                    price: 0,
                    tradeDate: tradeDate,
                    memo: memo.isEmpty ? nil : memo,
                    appliedRules: Array(selectedRules)
                )

                // 売却情報を設定して損益を記録
                trade.saleDate = tradeDate
                trade.saleAmount = NSDecimalNumber(decimal: amountDecimal)
                trade.saleQuantity = 0
                trade.salePrice = 0
            }
        } else {
            // 購入・売却
            guard let quantityInt = Int32(quantity),
                  let priceDecimal = Decimal(string: price) else { return }

            trade = tradeRepository.createTrade(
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

        // タグを保存
        if !selectedTags.isEmpty {
            trade.tags = Array(selectedTags)
        }

        tradeRepository.updateTrade(trade)

        // プレミアムユーザーでない場合、3回に1回広告を表示
        if !RevenueCatManager.shared.isPremium && shouldShowInterstitialAd() {
            if interstitialAd.interstitialAdLoaded {
                interstitialAd.presentInterstitial {
                    dismiss()
                }
            } else {
                dismiss()
            }
        } else {
            dismiss()
        }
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
