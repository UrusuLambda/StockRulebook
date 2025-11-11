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

    var localizedString: String {
        return NSLocalizedString(self.rawValue, comment: "")
    }
}

struct RecordsView: View {
    @StateObject private var tradeRepository = TradeRepository()
    @StateObject private var reflectionRepository = ReflectionRepository()
    @StateObject private var revenueCatManager = RevenueCatManager.shared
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
    @State private var expandedMonths: Set<String> = []
    @StateObject private var interstitialAd = Interstitial()

    // Trade type constants
    private let tradeTypeBuy = TradeType.buy.rawValue
    private let tradeTypeSell = TradeType.sell.rawValue
    private let tradeTypeProfitLoss = TradeType.profitLoss.rawValue
    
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

                        TextField(NSLocalizedString("検索", comment: ""), text: $searchText)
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

                if !revenueCatManager.isPremium {
                    VStack{
                        VStack{
                            AdMobBannerView()
                        }.frame(height:50)
                        Spacer()
                    }.frame(height:80)
                }

                if filteredRecords.isEmpty {
                    VStack(spacing: 24) {
                        Spacer()

                        Image(systemName: "square.and.pencil")
                            .font(.system(size: 64, weight: .thin))
                            .foregroundColor(.gray.opacity(0.2))

                        VStack(spacing: 8) {
                            Text(searchText.isEmpty ? NSLocalizedString("記録がありません", comment: "") : NSLocalizedString("検索結果なし", comment: ""))
                                .font(.system(size: 18, weight: .medium))
                                .foregroundColor(.black.opacity(0.7))
                                .tracking(0.5)

                            Text(searchText.isEmpty ? NSLocalizedString("取引や日記を記録しましょう", comment: "") : NSLocalizedString("別のキーワードで検索してください", comment: ""))
                                .font(.system(size: 14, weight: .regular))
                                .foregroundColor(.gray.opacity(0.5))
                        }

                        Spacer()
                    }
                } else {
                    if sortOption == .dateDesc {
                        // Grouped by month with accordion
                        let groupedRecords = groupRecordsByMonth(filteredRecords)

                        ScrollView {
                            LazyVStack(spacing: 16) {
                                ForEach(Array(groupedRecords.keys.sorted(by: >)), id: \.self) { monthKey in
                                    VStack(spacing: 0) {
                                        // Month Header
                                        Button(action: {
                                            if expandedMonths.contains(monthKey) {
                                                expandedMonths.remove(monthKey)
                                            } else {
                                                expandedMonths.insert(monthKey)
                                            }
                                        }) {
                                            HStack {
                                                Text(formatMonthKey(monthKey))
                                                    .font(.system(size: 15, weight: .semibold))
                                                    .foregroundColor(.black.opacity(0.8))

                                                Spacer()

                                                Image(systemName: expandedMonths.contains(monthKey) ? "chevron.down" : "chevron.right")
                                                    .font(.system(size: 13, weight: .medium))
                                                    .foregroundColor(.gray.opacity(0.5))
                                            }
                                            .padding(.horizontal, 20)
                                            .padding(.vertical, 12)
                                            .background(Color.gray.opacity(0.05))
                                        }

                                        // Records in this month
                                        if expandedMonths.contains(monthKey) {
                                            VStack(spacing: 12) {
                                                ForEach(groupedRecords[monthKey] ?? []) { record in
                                                    RecordCard(record: record)
                                                        .onTapGesture {
                                                            selectedRecord = record
                                                        }
                                                }
                                            }
                                            .padding(.horizontal, 20)
                                            .padding(.vertical, 12)
                                        }
                                    }
                                }
                            }
                            .padding(.top, 12)
                            .padding(.bottom, 100)
                        }
                    } else {
                        // Flat list for other sort options
                        ScrollView {
                            LazyVStack(spacing: 12) {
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
            
            interstitialAd.loadInterstitial()
        }
        .onChange(of: searchText) { _ in
            filterAndSortRecords()
        }
        .onChange(of: sortOption) { _ in
            filterAndSortRecords()
        }
        .animation(.easeInOut(duration: 0.25), value: showSearch)
        .confirmationDialog(NSLocalizedString("並び替え", comment: ""), isPresented: $showSortMenu, titleVisibility: .visible) {
            ForEach(SortOption.allCases, id: \.self) { option in
                Button(option.localizedString) {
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

        // デフォルトで全ての月のアコーディオンを開く
        if expandedMonths.isEmpty {
            let groupedRecords = groupRecordsByMonth(filteredRecords)
            expandedMonths = Set(groupedRecords.keys)
        }
    }

    private func filterAndSortRecords() {
        var records = combinedRecords

        // Filter by search text
        if !searchText.isEmpty {
            records = records.filter { record in
                if record.type == .trade, let trade = record.trade {
                    let matchesStockName = trade.stockName?.localizedCaseInsensitiveContains(searchText) ?? false
                    let matchesStockCode = trade.stockCode?.localizedCaseInsensitiveContains(searchText) ?? false
                    let matchesMemo = trade.memo?.localizedCaseInsensitiveContains(searchText) ?? false
                    let matchesTags = trade.tags.contains { $0.localizedCaseInsensitiveContains(searchText) }
                    return matchesStockName || matchesStockCode || matchesMemo || matchesTags
                } else if record.type == .diary, let reflection = record.reflection {
                    let matchesTitle = reflection.title?.localizedCaseInsensitiveContains(searchText) ?? false
                    let matchesContent = reflection.content?.localizedCaseInsensitiveContains(searchText) ?? false
                    let matchesTags = reflection.tags.contains { $0.localizedCaseInsensitiveContains(searchText) }
                    return matchesTitle || matchesContent || matchesTags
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

    private func groupRecordsByMonth(_ records: [RecordItem]) -> [String: [RecordItem]] {
        var grouped: [String: [RecordItem]] = [:]

        for record in records {
            let monthKey = monthKeyFromDate(record.date)
            if grouped[monthKey] == nil {
                grouped[monthKey] = []
            }
            grouped[monthKey]?.append(record)
        }

        return grouped
    }

    private func monthKeyFromDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM"
        return formatter.string(from: date)
    }

    private func formatMonthKey(_ monthKey: String) -> String {
        let components = monthKey.split(separator: "-")
        if components.count == 2,
           let year = Int(components[0]),
           let month = Int(components[1]) {
            return NSLocalizedString("\\(year)年\\(month)月", comment: "").replacingOccurrences(of: "\\(year)", with: "\(year)").replacingOccurrences(of: "\\(month)", with: "\(month)")
        }
        return monthKey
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

    // Trade type constants
    private let tradeTypeBuy = TradeType.buy.rawValue
    private let tradeTypeSell = TradeType.sell.rawValue
    private let tradeTypeProfitLoss = TradeType.profitLoss.rawValue

    var profitLossInfo: (profitLoss: Decimal, hasProfit: Bool)? {
        if record.type == .trade,
           let trade = record.trade {

            // 損益タイプの場合
            if trade.tradeType == tradeTypeProfitLoss,
               let saleAmount = trade.saleAmount as Decimal? {
                return (saleAmount, saleAmount >= 0)
            }

            // 購入タイプで売却情報がある場合
            if trade.tradeType == tradeTypeBuy,
               trade.saleDate != nil,
               let buyAmount = trade.amount as Decimal?,
               let saleAmount = trade.saleAmount as Decimal? {
                let profitLoss = trade.isShortSale ? (buyAmount - saleAmount) : (saleAmount - buyAmount)
                return (profitLoss, profitLoss >= 0)
            }
        }
        return nil
    }

    var isProfitLossTrade: Bool {
        if record.type == .trade,
           let trade = record.trade {
            return trade.tradeType == tradeTypeProfitLoss || trade.saleDate != nil || (trade.saleAmount as Decimal? ?? 0) > 0
        }
        return false
    }
    
    var recordTypeColor: Color {
        if record.type == .trade {
            return isProfitLossTrade ? .green.opacity(0.8) : .blue.opacity(0.8)
        } else {
            return .purple.opacity(0.8)
        }
    }
    
    var recordTypeText: String {
        if record.type == .trade {
            return isProfitLossTrade ? NSLocalizedString("損益", comment: "") : NSLocalizedString("取引", comment: "")
        } else {
            return NSLocalizedString("日記", comment: "")
        }
    }
    
    var body: some View {
        HStack(spacing: 0) {
            // グラデーション左ボーダー
            if let profitInfo = profitLossInfo {
                LinearGradient(
                    colors: profitInfo.hasProfit ?
                    [Color.green, Color.green.opacity(0.7)] :
                        [Color.red, Color.red.opacity(0.7)],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .frame(width: 4)
            } else {
                LinearGradient(
                    colors: record.type == .trade ?
                    [Color.blue, Color.blue.opacity(0.7)] :
                        [Color.purple, Color.purple.opacity(0.7)],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .frame(width: 4)
            }
            
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    HStack(spacing: 6) {
                        Image(systemName: record.type == .trade ? "yensign.circle.fill" : "book.fill")
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundColor(recordTypeColor)
                        
                        Text(recordTypeText)
                            .font(.system(size: 11, weight: .bold))
                            .foregroundColor(recordTypeColor)
                            .tracking(0.3)
                    }
                    
                    Spacer()
                    
                    Text(record.date.formatted(date: .abbreviated, time: .omitted))
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundColor(.gray.opacity(0.5))
                }
                
                if record.type == .trade, let trade = record.trade {
                    VStack(alignment: .leading, spacing: 6) {
                        HStack(alignment: .center, spacing: 8) {
                            Text(trade.stockName ?? "")
                                .font(.system(size: 16, weight: .bold))
                                .foregroundColor(.black.opacity(0.9))
                                .tracking(0.3)
                            
                            if trade.tradeType == tradeTypeBuy && trade.saleDate != nil {
                                Text(NSLocalizedString("売却済み", comment: ""))
                                    .font(.system(size: 9, weight: .black))
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 7)
                                    .padding(.vertical, 3)
                                    .background(
                                        LinearGradient(
                                            colors: [Color.green, Color.green.opacity(0.8)],
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        )
                                    )
                                    .cornerRadius(6)
                                    .shadow(color: Color.green.opacity(0.3), radius: 3, x: 0, y: 1)
                            }
                            
                            Spacer()
                        }
                        
                        // Show profit/loss if purchase has sale info
                        if let profitInfo = profitLossInfo {
                            // Profit/Loss - コンパクトに
                            HStack(spacing: 8) {
                                Image(systemName: profitInfo.hasProfit ? "arrow.up.circle.fill" : "arrow.down.circle.fill")
                                    .font(.system(size: 16))
                                    .foregroundColor(profitInfo.hasProfit ? .green : .red)
                                
                                VStack(alignment: .leading, spacing: 2) {
                                    Text("\(profitInfo.profitLoss >= 0 ? "+" : "")¥\(formatNumber(abs(profitInfo.profitLoss)))")
                                        .font(.system(size: 18, weight: .black))
                                        .foregroundColor(profitInfo.hasProfit ? .green : .red)
                                        .tracking(0.3)
                                    
                                    // Purchase and Sale amounts (small)
                                    HStack(spacing: 10) {
                                        if let buyAmount = trade.amount as Decimal? {
                                            Text(NSLocalizedString("購入", comment: "") + " ¥\(formatNumber(buyAmount))")
                                                .font(.system(size: 10, weight: .medium))
                                                .foregroundColor(.gray.opacity(0.6))
                                        }
                                        if let saleAmount = trade.saleAmount as Decimal? {
                                            Text(NSLocalizedString("売却", comment: "") + " ¥\(formatNumber(saleAmount))")
                                                .font(.system(size: 10, weight: .medium))
                                                .foregroundColor(.gray.opacity(0.6))
                                        }
                                    }
                                }
                                
                                Spacer()
                            }
                            .padding(.horizontal, 10)
                            .padding(.vertical, 8)
                            .background(
                                LinearGradient(
                                    colors: profitInfo.hasProfit ?
                                    [Color.green.opacity(0.08), Color.green.opacity(0.12)] :
                                        [Color.red.opacity(0.08), Color.red.opacity(0.12)],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .cornerRadius(8)
                            .shadow(
                                color: profitInfo.hasProfit ? Color.green.opacity(0.15) : Color.red.opacity(0.15),
                                radius: 4,
                                x: 0,
                                y: 2
                            )
                        } else {
                            // No profit/loss - show standard trade type and amount
                            HStack(alignment: .bottom, spacing: 8) {
                                Text(NSLocalizedString(trade.tradeType ?? "", comment: ""))
                                    .font(.system(size: 12, weight: .semibold))
                                    .foregroundColor(trade.tradeType == tradeTypeBuy ? .blue.opacity(0.7) : .red.opacity(0.7))
                                
                                Spacer()
                                
                                if let amount = trade.amount as Decimal? {
                                    Text("¥\(formatNumber(amount))")
                                        .font(.system(size: 15, weight: .bold))
                                        .foregroundColor(.black.opacity(0.85))
                                        .tracking(0.2)
                                }
                            }
                        }
                    }
                } else if record.type == .diary, let reflection = record.reflection {
                    VStack(alignment: .leading, spacing: 6) {
                        if let reflectionTitle = reflection.title, !reflectionTitle.isEmpty {
                            Text(reflectionTitle)
                                .font(.system(size: 16, weight: .bold))
                                .foregroundColor(.black.opacity(0.9))
                                .tracking(0.3)
                                .lineLimit(1)
                        }
                        
                        Text(reflection.content ?? "")
                            .font(.system(size: 14, weight: .regular))
                            .foregroundColor(.black.opacity(0.8))
                            .lineLimit((reflection.title != nil && !(reflection.title!.isEmpty)) ? 1 : 2)
                            .lineSpacing(3)
                            .tracking(0.2)
                    }
                }
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 12)
        }
        .background(
            ZStack {
                // ベース背景
                Color.white
                
                // 損益に応じたグラデーションオーバーレイ
                if let profitInfo = profitLossInfo {
                    LinearGradient(
                        colors: profitInfo.hasProfit ?
                        [Color.green.opacity(0.03), Color.green.opacity(0.05), Color.clear] :
                            [Color.red.opacity(0.03), Color.red.opacity(0.05), Color.clear],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                }
            }
        )
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.04), radius: 6, x: 0, y: 2)
        .shadow(color: Color.black.opacity(0.06), radius: 12, x: 0, y: 4)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(
                    LinearGradient(
                        colors: profitLossInfo != nil ?
                        (profitLossInfo!.hasProfit ?
                         [Color.green.opacity(0.15), Color.green.opacity(0.08)] :
                            [Color.red.opacity(0.15), Color.red.opacity(0.08)]) :
                            [Color.gray.opacity(0.06), Color.gray.opacity(0.03)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: 1
                )
        )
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

                        Text(NSLocalizedString("取引を記録", comment: ""))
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

                        Text(NSLocalizedString("日記を記録", comment: ""))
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
    @Environment(\.managedObjectContext) private var viewContext
    @StateObject private var tradeRepository = TradeRepository()

    let trade: Trade

    // Trade type constants
    private let tradeTypeBuy = TradeType.buy.rawValue
    private let tradeTypeSell = TradeType.sell.rawValue
    private let tradeTypeProfitLoss = TradeType.profitLoss.rawValue

    @State private var isEditing = false
    @State private var stockName = ""
    @State private var stockCode = ""
    @State private var tradeType: String
    @State private var quantity = ""
    @State private var price = ""
    @State private var currentPrice = ""
    @State private var tradeDate = Date()
    @State private var memo = ""
    @State private var selectedTags: Set<String> = []
    @State private var showTagInput = false
    @State private var newTag = ""
    @State private var showPairSelector = false
    @State private var saleDate: Date?
    @State private var salePrice = ""
    @State private var saleQuantity = ""
    @State private var hasSaleInfo = false
    @State private var showAddSaleInfo = false
    @State private var refreshTrigger = false
    @State private var showDeleteConfirmation = false
    @State private var selectedRules: Set<RulePolicy> = []
    @State private var violatedRules: Set<RulePolicy> = []
    @State private var showRuleSelector = false
    @State private var showViolationSelector = false

    init(trade: Trade) {
        self.trade = trade
        _tradeType = State(initialValue: TradeType.buy.rawValue)
    }

    var headerView: some View {
        HStack {
            Button(action: { dismiss() }) {
                Image(systemName: "xmark")
                    .font(.system(size: 18, weight: .medium))
                    .foregroundColor(.gray.opacity(0.6))
            }

            Spacer()

            if isEditing {
                Button(action: { saveTrade() }) {
                    Text(NSLocalizedString("保存", comment: ""))
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.blue)
                }
            } else {
                HStack(spacing: 16) {
                    Button(action: { showDeleteConfirmation = true }) {
                        Image(systemName: "trash")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundColor(.red.opacity(0.8))
                    }

                    Button(action: { startEditing() }) {
                        Text(NSLocalizedString("編集", comment: ""))
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.blue)
                    }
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
    }

    var contentView: some View {
        VStack(spacing: 24) {
            Image(systemName: "chart.bar.doc.horizontal")
                .font(.system(size: 56, weight: .thin))
                .foregroundColor(.blue.opacity(0.3))
                .padding(.top, 8)

            if isEditing {
                editingContent
            } else {
                displayContent
            }
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 40)
    }

    var editingContent: some View {
        VStack(spacing: 20) {
            StylishTextField(
                label: NSLocalizedString("銘柄名", comment: ""),
                text: $stockName,
                placeholder: NSLocalizedString("例: トヨタ自動車", comment: "")
            )

            StylishTextField(
                label: NSLocalizedString("銘柄コード", comment: ""),
                text: $stockCode,
                placeholder: NSLocalizedString("例: 7203", comment: ""),
                keyboardType: .numberPad
            )
            
            VStack(alignment: .leading, spacing: 10) {
                Text(NSLocalizedString("取引種別", comment: ""))
                    .font(.system(size: 13, weight: .medium))
                    .foregroundColor(.gray.opacity(0.7))
                    .tracking(0.5)
                
                HStack(spacing: 12) {
                    ForEach([tradeTypeProfitLoss, tradeTypeBuy, tradeTypeSell], id: \.self) { type in
                        Button(action: { tradeType = type }) {
                            Text(NSLocalizedString(type, comment: "Trade type"))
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

            if tradeType != tradeTypeProfitLoss {
                HStack(spacing: 12) {
                    StylishTextField(
                        label: NSLocalizedString("数量", comment: ""),
                        text: $quantity,
                        placeholder: "100",
                        keyboardType: .numberPad
                    )

                    StylishTextField(
                        label: NSLocalizedString("単価", comment: ""),
                        text: $price,
                        placeholder: "1000",
                        keyboardType: .decimalPad
                    )
                }

                StylishTextField(
                    label: NSLocalizedString("現在価格（任意）", comment: ""),
                    text: $currentPrice,
                    placeholder: "1200",
                    keyboardType: .decimalPad
                )
            } else {
                StylishTextField(
                    label: NSLocalizedString("損益額", comment: ""),
                    text: $salePrice,
                    placeholder: NSLocalizedString("+10000 または -5000", comment: ""),
                    keyboardType: .numbersAndPunctuation
                )
            }

            StylishDatePicker(selectedDate: $tradeDate, label: NSLocalizedString("取引日", comment: ""))

            StylishTextEditor(
                label: NSLocalizedString("メモ", comment: ""),
                text: $memo,
                placeholder: NSLocalizedString("取引に関するメモを入力...", comment: ""),
                minHeight: 100
            )
            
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
            
            // ルール選択セクション
            VStack(alignment: .leading, spacing: 10) {
                Text(NSLocalizedString("適用ルール", comment: ""))
                    .font(.system(size: 13, weight: .medium))
                    .foregroundColor(.gray.opacity(0.7))
                    .tracking(0.5)
                
                FlowLayout(spacing: 8) {
                    ForEach(Array(selectedRules), id: \.id) { rule in
                        HStack(spacing: 6) {
                            Text(rule.title ?? "")
                                .font(.system(size: 13, weight: .medium))
                                .foregroundColor(.green.opacity(0.8))
                                .tracking(0.2)
                            
                            Button(action: { selectedRules.remove(rule) }) {
                                Image(systemName: "xmark")
                                    .font(.system(size: 10, weight: .bold))
                                    .foregroundColor(.green.opacity(0.6))
                            }
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Color.green.opacity(0.1))
                        .cornerRadius(16)
                    }
                    
                    Button(action: { showRuleSelector = true }) {
                        HStack(spacing: 4) {
                            Image(systemName: "plus")
                                .font(.system(size: 12))
                            Text(NSLocalizedString("ルールを追加", comment: ""))
                                .font(.system(size: 13))
                        }
                        .foregroundColor(.green.opacity(0.7))
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Color.green.opacity(0.05))
                        .cornerRadius(16)
                    }
                }
            }
            
            VStack(alignment: .leading, spacing: 10) {
                Text(NSLocalizedString("違反ルール（任意）", comment: ""))
                    .font(.system(size: 13, weight: .medium))
                    .foregroundColor(.gray.opacity(0.7))
                    .tracking(0.5)
                
                FlowLayout(spacing: 8) {
                    ForEach(Array(violatedRules), id: \.id) { rule in
                        HStack(spacing: 6) {
                            Text(rule.title ?? "")
                                .font(.system(size: 13, weight: .medium))
                                .foregroundColor(.red.opacity(0.8))
                                .tracking(0.2)
                            
                            Button(action: { violatedRules.remove(rule) }) {
                                Image(systemName: "xmark")
                                    .font(.system(size: 10, weight: .bold))
                                    .foregroundColor(.red.opacity(0.6))
                            }
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Color.red.opacity(0.1))
                        .cornerRadius(16)
                    }
                    
                    Button(action: { showViolationSelector = true }) {
                        HStack(spacing: 4) {
                            Image(systemName: "plus")
                                .font(.system(size: 12))
                            Text(NSLocalizedString("違反を追加", comment: ""))
                                .font(.system(size: 13))
                        }
                        .foregroundColor(.red.opacity(0.7))
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Color.red.opacity(0.05))
                        .cornerRadius(16)
                    }
                }
            }
            
            if tradeType == tradeTypeBuy {
                VStack(alignment: .leading, spacing: 16) {
                    Rectangle()
                        .fill(Color.gray.opacity(0.1))
                        .frame(height: 1)
                        .padding(.vertical, 8)
                    
                    HStack {
                        Text(NSLocalizedString("売却情報（任意）", comment: ""))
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
                        ), label: NSLocalizedString("売却日", comment: ""))

                        HStack(spacing: 12) {
                            StylishTextField(
                                label: NSLocalizedString("売却数量", comment: ""),
                                text: $saleQuantity,
                                placeholder: quantity.isEmpty ? "100" : quantity,
                                keyboardType: .numberPad
                            )

                            StylishTextField(
                                label: NSLocalizedString("売却単価", comment: ""),
                                text: $salePrice,
                                placeholder: "1200",
                                keyboardType: .decimalPad
                            )
                        }
                    }
                }
            }
        }
    }

    var displayContent: some View {
        VStack(alignment: .leading, spacing: 20) {
            VStack(alignment: .leading, spacing: 8) {
                Text(NSLocalizedString("銘柄", comment: ""))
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
                                    label: NSLocalizedString("取引種別", comment: ""),
                                    value: trade.tradeType ?? "",
                                    valueColor: trade.tradeType == tradeTypeBuy ? .blue : (trade.tradeType == tradeTypeProfitLoss ? .green : .red)
                                )

                                if trade.tradeType != tradeTypeProfitLoss {
                                    DetailRow(
                                        label: NSLocalizedString("数量", comment: ""),
                                        value: "\(trade.quantity)" + NSLocalizedString("株", comment: "")
                                    )

                                    DetailRow(
                                        label: NSLocalizedString("単価", comment: ""),
                                        value: "¥\(formatNumber(trade.price as Decimal? ?? 0))"
                                    )

                                    DetailRow(
                                        label: NSLocalizedString("合計金額", comment: ""),
                                        value: "¥\(formatNumber(trade.amount as Decimal? ?? 0))",
                                        valueColor: .blue,
                                        isLarge: true
                                    )
                                } else {
                                    // 損益タイプの場合
                                    let profitLoss = trade.saleAmount as Decimal? ?? 0
                                    DetailRow(
                                        label: NSLocalizedString("損益", comment: ""),
                                        value: "\(profitLoss >= 0 ? "+" : "")¥\(formatNumber(abs(profitLoss)))",
                                        valueColor: profitLoss >= 0 ? .green : .red,
                                        isLarge: true
                                    )
                                }

                                if trade.tradeType != tradeTypeProfitLoss,
                                   let currentPriceDecimal = Decimal(string: currentPrice), currentPriceDecimal > 0 {
                                    let profitLoss = (currentPriceDecimal - (trade.price as Decimal? ?? 0)) * Decimal(trade.quantity)
                                    DetailRow(
                                        label: trade.tradeType == tradeTypeBuy ? NSLocalizedString("含み損益", comment: "") : NSLocalizedString("実現損益", comment: ""),
                                        value: "\(profitLoss >= 0 ? "+" : "")¥\(formatNumber(abs(profitLoss)))",
                                        valueColor: profitLoss >= 0 ? .green : .red,
                                        isLarge: true
                                    )
                                }

                                DetailRow(
                                    label: NSLocalizedString("取引日", comment: ""),
                                    value: trade.tradeDate?.formatted(date: .long, time: .omitted) ?? ""
                                )

                                if let tradeMemo = trade.memo, !tradeMemo.isEmpty {
                                    VStack(alignment: .leading, spacing: 8) {
                                        Text(NSLocalizedString("メモ", comment: ""))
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

                                // タグ表示
                                if !trade.tags.isEmpty {
                                    VStack(alignment: .leading, spacing: 8) {
                                        Text(NSLocalizedString("タグ", comment: ""))
                                            .font(.system(size: 13, weight: .medium))
                                            .foregroundColor(.gray.opacity(0.7))
                                            .tracking(0.5)

                                        FlowLayout(spacing: 8) {
                                            ForEach(trade.tags, id: \.self) { tag in
                                                Text(tag)
                                                    .font(.system(size: 13, weight: .medium))
                                                    .foregroundColor(.blue.opacity(0.8))
                                                    .tracking(0.2)
                                                    .padding(.horizontal, 12)
                                                    .padding(.vertical, 6)
                                                    .background(Color.blue.opacity(0.1))
                                                    .cornerRadius(16)
                                            }
                                        }
                                    }
                                }

                                // Sale info section for purchase trades
                                if trade.tradeType == tradeTypeBuy && trade.saleDate != nil {
                                    Rectangle()
                                        .fill(Color.gray.opacity(0.1))
                                        .frame(height: 1)
                                        .padding(.vertical, 8)

                                    VStack(alignment: .leading, spacing: 16) {
                                        Text(NSLocalizedString("売却情報", comment: ""))
                                            .font(.system(size: 15, weight: .semibold))
                                            .foregroundColor(.black.opacity(0.8))
                                            .tracking(0.5)

                                        DetailRow(
                                            label: NSLocalizedString("売却日", comment: ""),
                                            value: trade.saleDate?.formatted(date: .long, time: .omitted) ?? ""
                                        )

                                        DetailRow(
                                            label: NSLocalizedString("売却数量", comment: ""),
                                            value: "\(trade.saleQuantity)" + NSLocalizedString("株", comment: "")
                                        )

                                        DetailRow(
                                            label: NSLocalizedString("売却単価", comment: ""),
                                            value: "¥\(formatNumber(trade.salePrice as Decimal? ?? 0))"
                                        )

                                        DetailRow(
                                            label: NSLocalizedString("売却金額", comment: ""),
                                            value: "¥\(formatNumber(trade.saleAmount as Decimal? ?? 0))",
                                            valueColor: .red,
                                            isLarge: true
                                        )

                                        // Calculate profit/loss
                                        if let buyAmount = trade.amount as Decimal?,
                                           let saleAmount = trade.saleAmount as Decimal? {
                                            let profitLoss = trade.isShortSale ? (buyAmount - saleAmount) : (saleAmount - buyAmount)
                                            HStack {
                                                Text(NSLocalizedString("実現損益", comment: ""))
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
                                        Text(trade.tradeType == tradeTypeBuy ? NSLocalizedString("売却取引", comment: "") : NSLocalizedString("購入取引", comment: ""))
                                            .font(.system(size: 13, weight: .medium))
                                            .foregroundColor(.gray.opacity(0.7))
                                            .tracking(0.5)

                                        Spacer()

                                        if trade.pairedTrade == nil {
                                            Button(action: { showPairSelector = true }) {
                                                HStack(spacing: 4) {
                                                    Image(systemName: "link")
                                                        .font(.system(size: 12))
                                                    Text(NSLocalizedString("ペアリング", comment: ""))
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
                                                .fill(paired.tradeType == tradeTypeBuy ? Color.blue.opacity(0.7) : Color.red.opacity(0.7))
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
                                                        .foregroundColor(paired.tradeType == tradeTypeBuy ? .blue.opacity(0.8) : .red.opacity(0.8))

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
                                        let buyTrade = trade.tradeType == tradeTypeBuy ? trade : paired
                                        let sellTrade = trade.tradeType == tradeTypeSell ? trade : paired
                                        if let buyAmount = buyTrade.amount as Decimal?,
                                           let sellAmount = sellTrade.amount as Decimal? {
                                            let profitLoss = buyTrade.isShortSale ? (buyAmount - sellAmount) : (sellAmount - buyAmount)
                                            HStack {
                                                Text(NSLocalizedString("実現損益", comment: ""))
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

                                            Text(NSLocalizedString("ペアリングなし", comment: ""))
                                                .font(.system(size: 14, weight: .regular))
                                                .tracking(0.3)
                                                .foregroundColor(.gray.opacity(0.5))
                                        }
                                        .frame(maxWidth: .infinity)
                                        .padding(.vertical, 24)
                                    }
                                }

                                // Sale button for purchase trades without sale info (not for 損益 type)
                                if trade.tradeType == tradeTypeBuy && trade.saleDate == nil && !isEditing {
                                    Rectangle()
                                        .fill(Color.gray.opacity(0.1))
                                        .frame(height: 1)
                                        .padding(.vertical, 20)

                                    Button(action: { showAddSaleInfo = true }) {
                                        HStack {
                                            Image(systemName: "yensign.circle.fill")
                                                .font(.system(size: 24, weight: .medium))

                                            Text(NSLocalizedString("売却", comment: ""))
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
    }

    var body: some View {
        VStack(spacing: 0) {
            headerView
            ScrollView {
                contentView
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
                    // Refresh the object from Core Data
                    viewContext.refresh(trade, mergeChanges: true)
                    loadTradeData()
                    refreshTrigger.toggle()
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
        .alert(NSLocalizedString("取引を削除", comment: ""), isPresented: $showDeleteConfirmation) {
            Button(NSLocalizedString("キャンセル", comment: ""), role: .cancel) {}
            Button(NSLocalizedString("削除", comment: ""), role: .destructive) {
                deleteTrade()
            }
        } message: {
            Text(NSLocalizedString("この取引を削除してもよろしいですか？", comment: ""))
        }
        .id(refreshTrigger)
    }

    private func loadTradeData() {
        stockName = trade.stockName ?? ""
        stockCode = trade.stockCode ?? ""
        tradeType = trade.tradeType ?? tradeTypeBuy
        quantity = "\(trade.quantity)"
        price = "\(trade.price ?? 0)"
        currentPrice = trade.currentPrice != nil && (trade.currentPrice as Decimal? ?? 0) > 0 ? "\(trade.currentPrice ?? 0)" : ""
        tradeDate = trade.tradeDate ?? Date()
        memo = trade.memo ?? ""
        selectedTags = Set(trade.tags)
        selectedRules = Set(trade.appliedRulesArray)
        violatedRules = Set(trade.violatedRulesArray)

        if trade.tradeType == tradeTypeProfitLoss {
            // 損益タイプの場合、saleAmountに損益額が入っている
            salePrice = trade.saleAmount != nil && (trade.saleAmount as Decimal? ?? 0) != 0 ? "\(trade.saleAmount ?? 0)" : ""
        } else if trade.tradeType == tradeTypeBuy {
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

        if tradeType == tradeTypeProfitLoss {
            // 損益タイプの場合
            trade.quantity = 0
            trade.price = 0
            trade.amount = 0
            trade.currentPrice = nil

            if let profitLossDecimal = Decimal(string: salePrice) {
                trade.saleAmount = NSDecimalNumber(decimal: profitLossDecimal)
                trade.saleDate = tradeDate
                trade.saleQuantity = 0
                trade.salePrice = 0
            }
        } else {
            // 購入・売却タイプの場合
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
        }

        trade.tradeDate = tradeDate
        trade.memo = memo.isEmpty ? nil : memo
        trade.tags = Array(selectedTags)

        // Save applied rules
        let currentAppliedRules = Set(trade.appliedRulesArray)
        for rule in currentAppliedRules {
            if !selectedRules.contains(rule) {
                trade.removeFromAppliedRules(rule)
            }
        }
        for rule in selectedRules {
            if !currentAppliedRules.contains(rule) {
                trade.addToAppliedRules(rule)
            }
        }

        // Save violated rules
        let currentViolatedRules = Set(trade.violatedRulesArray)
        for rule in currentViolatedRules {
            if !violatedRules.contains(rule) {
                trade.removeFromViolatedRules(rule)
            }
        }
        for rule in violatedRules {
            if !currentViolatedRules.contains(rule) {
                trade.addToViolatedRules(rule)
            }
        }

        // Save sale info if exists
        if tradeType == tradeTypeBuy {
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

    private func deleteTrade() {
        tradeRepository.deleteTrade(trade)
        dismiss()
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

    // Trade type constants
    private let tradeTypeBuy = TradeType.buy.rawValue
    private let tradeTypeSell = TradeType.sell.rawValue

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

                Text(trade.tradeType == tradeTypeBuy ? NSLocalizedString("売却取引を選択", comment: "") : NSLocalizedString("購入取引を選択", comment: ""))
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

                    Text(trade.tradeType == tradeTypeBuy ? NSLocalizedString("売却取引がありません", comment: "") : NSLocalizedString("購入取引がありません", comment: ""))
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
                                        .fill(availableTrade.tradeType == tradeTypeBuy ? Color.blue.opacity(0.7) : Color.red.opacity(0.7))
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
                                                .foregroundColor(availableTrade.tradeType == tradeTypeBuy ? .blue.opacity(0.8) : .red.opacity(0.8))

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
        let targetType = trade.tradeType == tradeTypeBuy ? tradeTypeSell : tradeTypeBuy

        availableTrades = allTrades.filter { $0.tradeType == targetType && $0.pairedTrade == nil && $0.id != trade.id }
    }

    private func formatNumber(_ number: Decimal) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = ","
        return formatter.string(from: NSDecimalNumber(decimal: number)) ?? "0"
    }
}
