//
//  RecordsView.swift
//  StockRulebook
//
//  Created by ThothChildren on 2025/10/25.
//

import SwiftUI

enum RecordType {
    case trade
    case diary
}

enum SortOption: String, CaseIterable {
    case dateDesc = "新しい順"
    case dateAsc = "古い順"
    case typeTradeFirst = "取引優先"
    case typeDiaryFirst = "日記優先"
}

struct RecordsView: View {
    @StateObject private var tradeRepository = TradeRepository()
    @StateObject private var reflectionRepository = ReflectionRepository()
    @State private var trades: [Trade] = []
    @State private var reflections: [Reflection] = []
    @State private var combinedRecords: [RecordItem] = []
    @State private var filteredRecords: [RecordItem] = []
    @State private var showAddMenu = false
    @State private var showAddTrade = false
    @State private var showAddDiary = false
    @State private var selectedRecord: RecordItem?
    @State private var showSearch = false
    @State private var searchText = ""
    @State private var showSortMenu = false
    @State private var sortOption: SortOption = .dateDesc

    var body: some View {
        ZStack {
            VStack(spacing: 0) {
                // Header with search and sort
                HStack {
                    Button(action: { showSearch.toggle() }) {
                        Image(systemName: "magnifyingglass")
                            .font(.system(size: 20, weight: .medium))
                            .foregroundColor(.gray.opacity(0.6))
                    }

                    Spacer()

                    Button(action: { showSortMenu = true }) {
                        Image(systemName: "arrow.up.arrow.down")
                            .font(.system(size: 20, weight: .medium))
                            .foregroundColor(.gray.opacity(0.6))
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 60)
                .padding(.bottom, 16)
                .background(Color.white)

                if showSearch {
                    HStack(spacing: 12) {
                        Image(systemName: "magnifyingglass")
                            .font(.system(size: 16))
                            .foregroundColor(.gray.opacity(0.5))

                        TextField("検索", text: $searchText)
                            .font(.system(size: 16, weight: .regular))
                            .tracking(0.3)

                        if !searchText.isEmpty {
                            Button(action: { searchText = "" }) {
                                Image(systemName: "xmark.circle.fill")
                                    .font(.system(size: 16))
                                    .foregroundColor(.gray.opacity(0.4))
                            }
                        }
                    }
                    .padding()
                    .background(Color.gray.opacity(0.05))
                    .cornerRadius(10)
                    .padding(.horizontal, 20)
                    .padding(.bottom, 16)
                    .transition(.move(edge: .top).combined(with: .opacity))
                }

                if filteredRecords.isEmpty {
                    VStack(spacing: 24) {
                        Spacer()

                        Image(systemName: "square.and.pencil")
                            .font(.system(size: 64, weight: .thin))
                            .foregroundColor(.gray.opacity(0.2))

                        VStack(spacing: 8) {
                            Text(searchText.isEmpty ? "記録がありません" : "検索結果なし")
                                .font(.system(size: 18, weight: .medium))
                                .foregroundColor(.black.opacity(0.7))
                                .tracking(0.5)

                            Text(searchText.isEmpty ? "取引や日記を記録しましょう" : "別のキーワードで検索してください")
                                .font(.system(size: 14, weight: .regular))
                                .foregroundColor(.gray.opacity(0.5))
                        }

                        Spacer()
                    }
                } else {
                    ScrollView {
                        LazyVStack(spacing: 16) {
                            ForEach(filteredRecords) { record in
                                RecordCard(record: record)
                                    .onTapGesture {
                                        selectedRecord = record
                                    }
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 12)
                        .padding(.bottom, 100)
                    }
                }
            }

            VStack {
                Spacer()
                HStack {
                    Spacer()
                    Button(action: {
                        showAddMenu = true
                    }) {
                        Image(systemName: "plus")
                            .font(.system(size: 24, weight: .medium))
                            .foregroundColor(.white)
                            .frame(width: 60, height: 60)
                            .background(
                                Circle()
                                    .fill(
                                        LinearGradient(
                                            colors: [Color.blue, Color.blue.opacity(0.8)],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .shadow(color: Color.blue.opacity(0.25), radius: 16, x: 0, y: 8)
                            )
                    }
                    .padding(.trailing, 24)
                    .padding(.bottom, 100)
                }
            }
        }
        .background(Color.white)
        .onAppear {
            refreshRecords()
        }
        .onChange(of: searchText) { _ in
            filterAndSortRecords()
        }
        .onChange(of: sortOption) { _ in
            filterAndSortRecords()
        }
        .animation(.easeInOut(duration: 0.25), value: showSearch)
        .confirmationDialog("並び替え", isPresented: $showSortMenu, titleVisibility: .visible) {
            ForEach(SortOption.allCases, id: \.self) { option in
                Button(option.rawValue) {
                    sortOption = option
                }
            }
        }
        .sheet(isPresented: $showAddMenu) {
            AddRecordTypeSelector(
                onSelectTrade: {
                    showAddMenu = false
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                        showAddTrade = true
                    }
                },
                onSelectDiary: {
                    showAddMenu = false
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                        showAddDiary = true
                    }
                }
            )
            .presentationDetents([.height(200)])
            .presentationDragIndicator(.visible)
        }
        .fullScreenCover(isPresented: $showAddTrade) {
            AddTradeView(preselectedRule: nil)
                .onDisappear {
                    refreshRecords()
                }
        }
        .fullScreenCover(isPresented: $showAddDiary) {
            AddReflectionView()
                .onDisappear {
                    refreshRecords()
                }
        }
        .fullScreenCover(item: $selectedRecord) { record in
            if record.type == .trade, let trade = record.trade {
                TradeDetailView(trade: trade)
                    .onDisappear {
                        refreshRecords()
                    }
            } else if record.type == .diary, let reflection = record.reflection {
                ReflectionDetailView(reflection: reflection)
                    .onDisappear {
                        refreshRecords()
                    }
            }
        }
    }

    private func refreshRecords() {
        trades = tradeRepository.fetchAllTrades()
        reflections = reflectionRepository.fetchAllReflections()

        var records: [RecordItem] = []
        records.append(contentsOf: trades.map { RecordItem(trade: $0) })
        records.append(contentsOf: reflections.map { RecordItem(reflection: $0) })

        combinedRecords = records
        filterAndSortRecords()
    }

    private func filterAndSortRecords() {
        var records = combinedRecords

        // Filter by search text
        if !searchText.isEmpty {
            records = records.filter { record in
                if record.type == .trade, let trade = record.trade {
                    return (trade.stockName?.localizedCaseInsensitiveContains(searchText) ?? false) ||
                           (trade.stockCode?.localizedCaseInsensitiveContains(searchText) ?? false) ||
                           (trade.memo?.localizedCaseInsensitiveContains(searchText) ?? false)
                } else if record.type == .diary, let reflection = record.reflection {
                    return reflection.content?.localizedCaseInsensitiveContains(searchText) ?? false
                }
                return false
            }
        }

        // Sort records
        switch sortOption {
        case .dateDesc:
            records.sort { $0.date > $1.date }
        case .dateAsc:
            records.sort { $0.date < $1.date }
        case .typeTradeFirst:
            records.sort { record1, record2 in
                if record1.type == record2.type {
                    return record1.date > record2.date
                }
                return record1.type == .trade
            }
        case .typeDiaryFirst:
            records.sort { record1, record2 in
                if record1.type == record2.type {
                    return record1.date > record2.date
                }
                return record1.type == .diary
            }
        }

        filteredRecords = records
    }
}

struct RecordItem: Identifiable {
    let id = UUID()
    let type: RecordType
    let trade: Trade?
    let reflection: Reflection?
    let date: Date

    init(trade: Trade) {
        self.type = .trade
        self.trade = trade
        self.reflection = nil
        self.date = trade.tradeDate ?? Date()
    }

    init(reflection: Reflection) {
        self.type = .diary
        self.trade = nil
        self.reflection = reflection
        self.date = reflection.reflectionDate ?? Date()
    }
}

struct RecordCard: View {
    let record: RecordItem

    var body: some View {
        HStack(spacing: 0) {
            Rectangle()
                .fill(record.type == .trade ? Color.blue.opacity(0.7) : Color.purple.opacity(0.6))
                .frame(width: 4)

            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    HStack(spacing: 6) {
                        Image(systemName: record.type == .trade ? "yensign.circle.fill" : "book.fill")
                            .font(.system(size: 12))
                            .foregroundColor(record.type == .trade ? .blue.opacity(0.7) : .purple.opacity(0.7))

                        Text(record.type == .trade ? "取引" : "日記")
                            .font(.system(size: 13, weight: .medium))
                            .foregroundColor(record.type == .trade ? .blue.opacity(0.7) : .purple.opacity(0.7))
                            .tracking(0.3)
                    }

                    Spacer()

                    Text(record.date.formatted(date: .abbreviated, time: .omitted))
                        .font(.system(size: 12, weight: .regular))
                        .foregroundColor(.gray.opacity(0.5))
                }

                if record.type == .trade, let trade = record.trade {
                    VStack(alignment: .leading, spacing: 6) {
                        HStack {
                            Text(trade.stockName ?? "")
                                .font(.system(size: 17, weight: .semibold))
                                .foregroundColor(.black)
                                .tracking(0.2)

                            if trade.tradeType == "購入" && trade.saleDate != nil {
                                Text("売却済み")
                                    .font(.system(size: 11, weight: .semibold))
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 3)
                                    .background(Color.green.opacity(0.8))
                                    .cornerRadius(4)
                            }
                        }

                        HStack {
                            Text(trade.tradeType ?? "")
                                .font(.system(size: 14, weight: .medium))
                                .foregroundColor(trade.tradeType == "購入" ? .blue : .red)

                            Spacer()

                            if let amount = trade.amount as Decimal? {
                                Text("¥\(formatNumber(amount))")
                                    .font(.system(size: 16, weight: .bold))
                                    .foregroundColor(.black)
                            }
                        }

                        // Show profit/loss if purchase has sale info
                        if trade.tradeType == "購入" && trade.saleDate != nil {
                            if let buyAmount = trade.amount as Decimal?,
                               let saleAmount = trade.saleAmount as Decimal? {
                                let profitLoss = trade.isShortSale ? (buyAmount - saleAmount) : (saleAmount - buyAmount)
                                HStack {
                                    Text("損益")
                                        .font(.system(size: 12, weight: .medium))
                                        .foregroundColor(.gray.opacity(0.6))

                                    Spacer()

                                    Text("\(profitLoss >= 0 ? "+" : "")¥\(formatNumber(abs(profitLoss)))")
                                        .font(.system(size: 14, weight: .bold))
                                        .foregroundColor(profitLoss >= 0 ? .green.opacity(0.8) : .red.opacity(0.8))
                                }
                            }
                        }
                    }
                } else if record.type == .diary, let reflection = record.reflection {
                    Text(reflection.content ?? "")
                        .font(.system(size: 15, weight: .regular))
                        .foregroundColor(.black.opacity(0.8))
                        .lineLimit(3)
                        .lineSpacing(4)
                        .tracking(0.3)
                }
            }
            .padding(16)
        }
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.03), radius: 10, x: 0, y: 4)
    }

    private func formatNumber(_ number: Decimal) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = ","
        return formatter.string(from: NSDecimalNumber(decimal: number)) ?? "0"
    }
}

struct AddRecordTypeSelector: View {
    let onSelectTrade: () -> Void
    let onSelectDiary: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            RoundedRectangle(cornerRadius: 3)
                .fill(Color.gray.opacity(0.3))
                .frame(width: 40, height: 5)
                .padding(.top, 12)

            VStack(spacing: 12) {
                Button(action: onSelectTrade) {
                    HStack {
                        Image(systemName: "yensign.circle.fill")
                            .font(.system(size: 22))
                            .foregroundColor(.blue)

                        Text("取引を記録")
                            .font(.system(size: 17, weight: .medium))
                            .foregroundColor(.black)
                            .tracking(0.3)

                        Spacer()

                        Image(systemName: "chevron.right")
                            .font(.system(size: 14))
                            .foregroundColor(.gray.opacity(0.4))
                    }
                    .padding()
                    .background(Color.gray.opacity(0.04))
                    .cornerRadius(10)
                }

                Button(action: onSelectDiary) {
                    HStack {
                        Image(systemName: "book.fill")
                            .font(.system(size: 22))
                            .foregroundColor(.purple)

                        Text("日記を記録")
                            .font(.system(size: 17, weight: .medium))
                            .foregroundColor(.black)
                            .tracking(0.3)

                        Spacer()

                        Image(systemName: "chevron.right")
                            .font(.system(size: 14))
                            .foregroundColor(.gray.opacity(0.4))
                    }
                    .padding()
                    .background(Color.gray.opacity(0.04))
                    .cornerRadius(10)
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 24)

            Spacer()
        }
    }
}

struct TradeDetailView: View {
    @Environment(\.dismiss) var dismiss
    @StateObject private var tradeRepository = TradeRepository()

    let trade: Trade

    @State private var isEditing = false
    @State private var stockName = ""
    @State private var stockCode = ""
    @State private var tradeType = "購入"
    @State private var quantity = ""
    @State private var price = ""
    @State private var currentPrice = ""
    @State private var tradeDate = Date()
    @State private var memo = ""
    @State private var showPairSelector = false
    @State private var saleDate: Date?
    @State private var salePrice = ""
    @State private var saleQuantity = ""
    @State private var hasSaleInfo = false
    @State private var showAddSaleInfo = false

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Button(action: { dismiss() }) {
                    Image(systemName: "xmark")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(.gray.opacity(0.6))
                }

                Spacer()

                if isEditing {
                    Button(action: { saveTrade() }) {
                        Text("保存")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.blue)
                    }
                } else {
                    Button(action: { startEditing() }) {
                        Text("編集")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.blue)
                    }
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
                VStack(spacing: 24) {
                    Image(systemName: "chart.bar.doc.horizontal")
                        .font(.system(size: 56, weight: .thin))
                        .foregroundColor(.blue.opacity(0.3))
                        .padding(.top, 8)

                    if isEditing {
                        VStack(spacing: 20) {
                            StylishTextField(
                                label: "銘柄名",
                                text: $stockName,
                                placeholder: "例: トヨタ自動車"
                            )

                            StylishTextField(
                                label: "銘柄コード",
                                text: $stockCode,
                                placeholder: "例: 7203",
                                keyboardType: .numberPad
                            )

                            VStack(alignment: .leading, spacing: 10) {
                                Text("取引種別")
                                    .font(.system(size: 13, weight: .medium))
                                    .foregroundColor(.gray.opacity(0.7))
                                    .tracking(0.5)

                                HStack(spacing: 12) {
                                    ForEach(["購入", "売却"], id: \.self) { type in
                                        Button(action: { tradeType = type }) {
                                            Text(type)
                                                .font(.system(size: 15, weight: .medium))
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

                            HStack(spacing: 12) {
                                StylishTextField(
                                    label: "数量",
                                    text: $quantity,
                                    placeholder: "100",
                                    keyboardType: .numberPad
                                )

                                StylishTextField(
                                    label: "単価",
                                    text: $price,
                                    placeholder: "1000",
                                    keyboardType: .decimalPad
                                )
                            }

                            StylishTextField(
                                label: "現在価格（任意）",
                                text: $currentPrice,
                                placeholder: "1200",
                                keyboardType: .decimalPad
                            )

                            StylishDatePicker(selectedDate: $tradeDate, label: "取引日")

                            StylishTextEditor(
                                label: "メモ",
                                text: $memo,
                                placeholder: "取引に関するメモを入力...",
                                minHeight: 100
                            )

                            if tradeType == "購入" {
                                VStack(alignment: .leading, spacing: 16) {
                                    Rectangle()
                                        .fill(Color.gray.opacity(0.1))
                                        .frame(height: 1)
                                        .padding(.vertical, 8)

                                    HStack {
                                        Text("売却情報（任意）")
                                            .font(.system(size: 15, weight: .semibold))
                                            .foregroundColor(.black.opacity(0.8))
                                            .tracking(0.5)

                                        Spacer()

                                        Toggle("", isOn: $hasSaleInfo)
                                            .labelsHidden()
                                    }

                                    if hasSaleInfo {
                                        StylishDatePicker(selectedDate: Binding(
                                            get: { saleDate ?? Date() },
                                            set: { saleDate = $0 }
                                        ), label: "売却日")

                                        HStack(spacing: 12) {
                                            StylishTextField(
                                                label: "売却数量",
                                                text: $saleQuantity,
                                                placeholder: quantity.isEmpty ? "100" : quantity,
                                                keyboardType: .numberPad
                                            )

                                            StylishTextField(
                                                label: "売却単価",
                                                text: $salePrice,
                                                placeholder: "1200",
                                                keyboardType: .decimalPad
                                            )
                                        }
                                    }
                                }
                            }
                        }
                        .padding(.horizontal, 20)
                    } else {
                        VStack(alignment: .leading, spacing: 20) {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("銘柄")
                                    .font(.system(size: 13, weight: .medium))
                                    .foregroundColor(.gray.opacity(0.7))
                                    .tracking(0.5)

                                HStack {
                                    Text(trade.stockName ?? "")
                                        .font(.system(size: 24, weight: .bold))
                                        .tracking(0.5)
                                        .foregroundColor(.black)

                                    if let code = trade.stockCode, !code.isEmpty {
                                        Text("(\(code))")
                                            .font(.system(size: 16, weight: .medium))
                                            .tracking(0.3)
                                            .foregroundColor(.gray.opacity(0.6))
                                    }
                                }
                            }

                            VStack(alignment: .leading, spacing: 16) {
                                DetailRow(
                                    label: "取引種別",
                                    value: trade.tradeType ?? "",
                                    valueColor: trade.tradeType == "購入" ? .blue : .red
                                )

                                DetailRow(
                                    label: "数量",
                                    value: "\(trade.quantity)株"
                                )

                                DetailRow(
                                    label: "単価",
                                    value: "¥\(formatNumber(trade.price as Decimal? ?? 0))"
                                )

                                DetailRow(
                                    label: "合計金額",
                                    value: "¥\(formatNumber(trade.amount as Decimal? ?? 0))",
                                    valueColor: .blue,
                                    isLarge: true
                                )

                                if let currentPriceDecimal = Decimal(string: currentPrice), currentPriceDecimal > 0 {
                                    let profitLoss = (currentPriceDecimal - (trade.price as Decimal? ?? 0)) * Decimal(trade.quantity)
                                    DetailRow(
                                        label: trade.tradeType == "購入" ? "含み損益" : "実現損益",
                                        value: "\(profitLoss >= 0 ? "+" : "")¥\(formatNumber(abs(profitLoss)))",
                                        valueColor: profitLoss >= 0 ? .green : .red,
                                        isLarge: true
                                    )
                                }

                                DetailRow(
                                    label: "取引日",
                                    value: trade.tradeDate?.formatted(date: .long, time: .omitted) ?? ""
                                )

                                if let tradeMemo = trade.memo, !tradeMemo.isEmpty {
                                    VStack(alignment: .leading, spacing: 8) {
                                        Text("メモ")
                                            .font(.system(size: 13, weight: .medium))
                                            .foregroundColor(.gray.opacity(0.7))
                                            .tracking(0.5)

                                        Text(tradeMemo)
                                            .font(.system(size: 15, weight: .regular))
                                            .tracking(0.3)
                                            .foregroundColor(.gray.opacity(0.8))
                                            .lineSpacing(4)
                                            .padding()
                                            .frame(maxWidth: .infinity, alignment: .leading)
                                            .background(Color.white)
                                            .overlay(
                                                RoundedRectangle(cornerRadius: 10)
                                                    .stroke(Color.gray.opacity(0.15), lineWidth: 1.5)
                                            )
                                            .cornerRadius(10)
                                    }
                                }

                                // Sale info section for purchase trades
                                if trade.tradeType == "購入" && trade.saleDate != nil {
                                    Rectangle()
                                        .fill(Color.gray.opacity(0.1))
                                        .frame(height: 1)
                                        .padding(.vertical, 8)

                                    VStack(alignment: .leading, spacing: 16) {
                                        Text("売却情報")
                                            .font(.system(size: 15, weight: .semibold))
                                            .foregroundColor(.black.opacity(0.8))
                                            .tracking(0.5)

                                        DetailRow(
                                            label: "売却日",
                                            value: trade.saleDate?.formatted(date: .long, time: .omitted) ?? ""
                                        )

                                        DetailRow(
                                            label: "売却数量",
                                            value: "\(trade.saleQuantity)株"
                                        )

                                        DetailRow(
                                            label: "売却単価",
                                            value: "¥\(formatNumber(trade.salePrice as Decimal? ?? 0))"
                                        )

                                        DetailRow(
                                            label: "売却金額",
                                            value: "¥\(formatNumber(trade.saleAmount as Decimal? ?? 0))",
                                            valueColor: .red,
                                            isLarge: true
                                        )

                                        // Calculate profit/loss
                                        if let buyAmount = trade.amount as Decimal?,
                                           let saleAmount = trade.saleAmount as Decimal? {
                                            let profitLoss = trade.isShortSale ? (buyAmount - saleAmount) : (saleAmount - buyAmount)
                                            HStack {
                                                Text("実現損益")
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

                                Rectangle()
                                    .fill(Color.gray.opacity(0.1))
                                    .frame(height: 1)
                                    .padding(.vertical, 8)

                                // Pairing section
                                VStack(alignment: .leading, spacing: 12) {
                                    HStack {
                                        Text(trade.tradeType == "購入" ? "売却取引" : "購入取引")
                                            .font(.system(size: 13, weight: .medium))
                                            .foregroundColor(.gray.opacity(0.7))
                                            .tracking(0.5)

                                        Spacer()

                                        if trade.pairedTrade == nil {
                                            Button(action: { showPairSelector = true }) {
                                                HStack(spacing: 4) {
                                                    Image(systemName: "link")
                                                        .font(.system(size: 12))
                                                    Text("ペアリング")
                                                        .font(.system(size: 13, weight: .medium))
                                                        .tracking(0.3)
                                                }
                                                .foregroundColor(.blue.opacity(0.7))
                                            }
                                        }
                                    }

                                    if let paired = trade.pairedTrade {
                                        HStack(spacing: 0) {
                                            Rectangle()
                                                .fill(paired.tradeType == "購入" ? Color.blue.opacity(0.7) : Color.red.opacity(0.7))
                                                .frame(width: 4)

                                            HStack {
                                                VStack(alignment: .leading, spacing: 6) {
                                                    Text(paired.stockName ?? "")
                                                        .font(.system(size: 16, weight: .semibold))
                                                        .tracking(0.3)
                                                        .foregroundColor(.black)

                                                    Text(paired.tradeDate?.formatted(date: .abbreviated, time: .omitted) ?? "")
                                                        .font(.system(size: 13, weight: .regular))
                                                        .tracking(0.3)
                                                        .foregroundColor(.gray.opacity(0.6))
                                                }

                                                Spacer()

                                                VStack(alignment: .trailing, spacing: 6) {
                                                    Text(paired.tradeType ?? "")
                                                        .font(.system(size: 13, weight: .medium))
                                                        .tracking(0.3)
                                                        .foregroundColor(paired.tradeType == "購入" ? .blue.opacity(0.8) : .red.opacity(0.8))

                                                    if let amount = paired.amount as Decimal? {
                                                        Text("¥\(formatNumber(amount))")
                                                            .font(.system(size: 15, weight: .bold))
                                                            .tracking(0.3)
                                                            .foregroundColor(.black)
                                                    }
                                                }

                                                Button(action: {
                                                    trade.pairedTrade = nil
                                                    tradeRepository.updateTrade(trade)
                                                }) {
                                                    Image(systemName: "xmark.circle.fill")
                                                        .font(.system(size: 20))
                                                        .foregroundColor(.gray.opacity(0.4))
                                                }
                                                .padding(.leading, 8)
                                            }
                                            .padding(14)
                                        }
                                        .background(Color.white)
                                        .cornerRadius(10)
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 10)
                                                .stroke(Color.gray.opacity(0.15), lineWidth: 1.5)
                                        )

                                        // Profit/Loss calculation for paired trades
                                        let buyTrade = trade.tradeType == "購入" ? trade : paired
                                        let sellTrade = trade.tradeType == "売却" ? trade : paired
                                        if let buyAmount = buyTrade.amount as Decimal?,
                                           let sellAmount = sellTrade.amount as Decimal? {
                                            let profitLoss = buyTrade.isShortSale ? (buyAmount - sellAmount) : (sellAmount - buyAmount)
                                            HStack {
                                                Text("実現損益")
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
                                    } else {
                                        VStack(spacing: 8) {
                                            Image(systemName: "link.badge.plus")
                                                .font(.system(size: 24, weight: .thin))
                                                .foregroundColor(.gray.opacity(0.2))

                                            Text("ペアリングなし")
                                                .font(.system(size: 14, weight: .regular))
                                                .tracking(0.3)
                                                .foregroundColor(.gray.opacity(0.5))
                                        }
                                        .frame(maxWidth: .infinity)
                                        .padding(.vertical, 24)
                                    }
                                }

                                // Sale button for purchase trades without sale info
                                if trade.tradeType == "購入" && trade.saleDate == nil && !isEditing {
                                    Rectangle()
                                        .fill(Color.gray.opacity(0.1))
                                        .frame(height: 1)
                                        .padding(.vertical, 20)

                                    Button(action: { showAddSaleInfo = true }) {
                                        HStack {
                                            Image(systemName: "yensign.circle.fill")
                                                .font(.system(size: 24, weight: .medium))

                                            Text("売却")
                                                .font(.system(size: 18, weight: .semibold))
                                                .tracking(0.5)

                                            Spacer()

                                            Image(systemName: "arrow.right")
                                                .font(.system(size: 16, weight: .medium))
                                        }
                                        .foregroundColor(.white)
                                        .padding(20)
                                        .background(
                                            LinearGradient(
                                                colors: [Color.red.opacity(0.8), Color.red.opacity(0.6)],
                                                startPoint: .leading,
                                                endPoint: .trailing
                                            )
                                        )
                                        .cornerRadius(12)
                                        .shadow(color: Color.red.opacity(0.25), radius: 12, x: 0, y: 6)
                                    }
                                    .padding(.bottom, 20)
                                }
                            }
                        }
                        .padding(.horizontal, 20)
                    }
                }
                .padding(.bottom, 40)
            }
        }
        .background(Color.white)
        .onAppear {
            loadTradeData()
        }
        .fullScreenCover(isPresented: $showPairSelector) {
            TradePairSelectorView(trade: trade)
        }
        .fullScreenCover(isPresented: $showAddSaleInfo) {
            AddSaleInfoView(trade: trade)
                .onDisappear {
                    loadTradeData()
                }
        }
    }

    private func loadTradeData() {
        stockName = trade.stockName ?? ""
        stockCode = trade.stockCode ?? ""
        tradeType = trade.tradeType ?? "購入"
        quantity = "\(trade.quantity)"
        price = "\(trade.price ?? 0)"
        currentPrice = trade.currentPrice != nil && (trade.currentPrice as Decimal? ?? 0) > 0 ? "\(trade.currentPrice ?? 0)" : ""
        tradeDate = trade.tradeDate ?? Date()
        memo = trade.memo ?? ""

        if trade.tradeType == "購入" {
            hasSaleInfo = trade.saleDate != nil
            saleDate = trade.saleDate
            salePrice = trade.salePrice != nil && (trade.salePrice as Decimal? ?? 0) > 0 ? "\(trade.salePrice ?? 0)" : ""
            saleQuantity = trade.saleQuantity > 0 ? "\(trade.saleQuantity)" : ""
        }
    }

    private func startEditing() {
        loadTradeData()
        isEditing = true
    }

    private func saveTrade() {
        trade.stockName = stockName
        trade.stockCode = stockCode.isEmpty ? nil : stockCode
        trade.tradeType = tradeType

        if let qty = Int32(quantity), let prc = Decimal(string: price) {
            trade.quantity = qty
            trade.price = NSDecimalNumber(decimal: prc)
            trade.amount = NSDecimalNumber(decimal: prc * Decimal(qty))
        }

        if !currentPrice.isEmpty, let curPrc = Decimal(string: currentPrice) {
            trade.currentPrice = NSDecimalNumber(decimal: curPrc)
        } else {
            trade.currentPrice = nil
        }

        trade.tradeDate = tradeDate
        trade.memo = memo.isEmpty ? nil : memo

        // Save sale info if exists
        if tradeType == "購入" {
            if hasSaleInfo {
                trade.saleDate = saleDate
                if let saleQty = Int32(saleQuantity), let salePrc = Decimal(string: salePrice) {
                    trade.saleQuantity = saleQty
                    trade.salePrice = NSDecimalNumber(decimal: salePrc)
                    trade.saleAmount = NSDecimalNumber(decimal: salePrc * Decimal(saleQty))
                }
            } else {
                trade.saleDate = nil
                trade.saleQuantity = 0
                trade.salePrice = nil
                trade.saleAmount = nil
            }
        }

        tradeRepository.updateTrade(trade)
        isEditing = false
    }

    private func formatNumber(_ number: Decimal) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = ","
        return formatter.string(from: NSDecimalNumber(decimal: number)) ?? "0"
    }
}

struct DetailRow: View {
    let label: String
    let value: String
    var valueColor: Color = .black
    var isLarge: Bool = false

    var body: some View {
        HStack(alignment: .top) {
            Text(label)
                .font(.system(size: 13, weight: .medium))
                .foregroundColor(.gray.opacity(0.7))
                .tracking(0.5)
                .frame(width: 100, alignment: .leading)

            Spacer()

            Text(value)
                .font(.system(size: isLarge ? 20 : 16, weight: isLarge ? .bold : .semibold))
                .tracking(0.3)
                .foregroundColor(valueColor.opacity(0.9))
        }
        .padding(.vertical, 4)
    }
}

struct TradePairSelectorView: View {
    @Environment(\.dismiss) var dismiss
    @StateObject private var tradeRepository = TradeRepository()

    let trade: Trade

    @State private var availableTrades: [Trade] = []

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Button(action: { dismiss() }) {
                    Image(systemName: "xmark")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(.gray.opacity(0.6))
                }

                Spacer()

                Text(trade.tradeType == "購入" ? "売却取引を選択" : "購入取引を選択")
                    .font(.system(size: 18, weight: .semibold))
                    .tracking(0.5)

                Spacer()
                Spacer().frame(width: 44)
            }
            .padding()
            .background(Color.white)
            .overlay(
                Rectangle()
                    .frame(height: 1)
                    .foregroundColor(Color.gray.opacity(0.1)),
                alignment: .bottom
            )

            if availableTrades.isEmpty {
                VStack(spacing: 16) {
                    Spacer()

                    Image(systemName: "tray")
                        .font(.system(size: 56, weight: .thin))
                        .foregroundColor(.gray.opacity(0.2))

                    Text(trade.tradeType == "購入" ? "売却取引がありません" : "購入取引がありません")
                        .font(.system(size: 16, weight: .medium))
                        .tracking(0.3)
                        .foregroundColor(.gray.opacity(0.6))

                    Spacer()
                }
            } else {
                ScrollView {
                    LazyVStack(spacing: 12) {
                        ForEach(availableTrades, id: \.id) { availableTrade in
                            Button(action: {
                                trade.pairedTrade = availableTrade
                                tradeRepository.updateTrade(trade)
                                dismiss()
                            }) {
                                HStack(spacing: 0) {
                                    Rectangle()
                                        .fill(availableTrade.tradeType == "購入" ? Color.blue.opacity(0.7) : Color.red.opacity(0.7))
                                        .frame(width: 4)

                                    HStack {
                                        VStack(alignment: .leading, spacing: 6) {
                                            Text(availableTrade.stockName ?? "")
                                                .font(.system(size: 16, weight: .semibold))
                                                .tracking(0.3)
                                                .foregroundColor(.black)

                                            Text(availableTrade.tradeDate?.formatted(date: .abbreviated, time: .omitted) ?? "")
                                                .font(.system(size: 13, weight: .regular))
                                                .tracking(0.3)
                                                .foregroundColor(.gray.opacity(0.6))
                                        }

                                        Spacer()

                                        VStack(alignment: .trailing, spacing: 6) {
                                            Text(availableTrade.tradeType ?? "")
                                                .font(.system(size: 13, weight: .medium))
                                                .tracking(0.3)
                                                .foregroundColor(availableTrade.tradeType == "購入" ? .blue.opacity(0.8) : .red.opacity(0.8))

                                            if let amount = availableTrade.amount as Decimal? {
                                                Text("¥\(formatNumber(amount))")
                                                    .font(.system(size: 15, weight: .bold))
                                                    .tracking(0.3)
                                                    .foregroundColor(.black)
                                            }
                                        }

                                        Image(systemName: "chevron.right")
                                            .font(.system(size: 14))
                                            .foregroundColor(.gray.opacity(0.3))
                                            .padding(.leading, 8)
                                    }
                                    .padding(14)
                                }
                                .background(Color.white)
                                .cornerRadius(10)
                                .shadow(color: Color.black.opacity(0.03), radius: 8, x: 0, y: 4)
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                    .padding(20)
                }
            }
        }
        .background(Color.white)
        .onAppear {
            loadAvailableTrades()
        }
    }

    private func loadAvailableTrades() {
        let allTrades = tradeRepository.fetchAllTrades()
        let targetType = trade.tradeType == "購入" ? "売却" : "購入"

        availableTrades = allTrades.filter { $0.tradeType == targetType && $0.pairedTrade == nil && $0.id != trade.id }
    }

    private func formatNumber(_ number: Decimal) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = ","
        return formatter.string(from: NSDecimalNumber(decimal: number)) ?? "0"
    }
}
