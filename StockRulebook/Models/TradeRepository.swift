//
//  TradeRepository.swift
//  StockRulebook
//
//  Created by ThothChildren on 2025/10/25.
//

import CoreData
import Foundation

// MARK: - Trade Type Constants
/// Trade type constants used for database storage and business logic.
/// These values are stored in Core Data and should NOT be changed to maintain data integrity.
/// For display purposes, use the `localizedName` property.
struct TradeType {
    /// Raw value stored in database (Japanese for backward compatibility)
    let rawValue: String

    /// Localized display name
    var localizedName: String {
        NSLocalizedString(rawValue, comment: "Trade type: \(rawValue)")
    }

    // Database constants (DO NOT CHANGE - these are stored in Core Data)
    static let buy = TradeType(rawValue: "購入")
    static let sell = TradeType(rawValue: "売却")
    static let profitLoss = TradeType(rawValue: "損益")

    /// All available trade types
    static let allTypes = [buy, sell, profitLoss]
}

class TradeRepository: ObservableObject {
    private let viewContext: NSManagedObjectContext

    init(context: NSManagedObjectContext = PersistenceController.shared.container.viewContext) {
        self.viewContext = context
    }

    func fetchAllTrades() -> [Trade] {
        let request: NSFetchRequest<Trade> = Trade.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(keyPath: \Trade.tradeDate, ascending: false)]

        do {
            return try viewContext.fetch(request)
        } catch {
            print("Error fetching trades: \(error)")
            return []
        }
    }

    func fetchTradesForRule(_ rule: RulePolicy) -> [Trade] {
        let request: NSFetchRequest<Trade> = Trade.fetchRequest()
        request.predicate = NSPredicate(format: "ANY appliedRules == %@ OR ANY violatedRules == %@", rule, rule)
        request.sortDescriptors = [NSSortDescriptor(keyPath: \Trade.tradeDate, ascending: false)]

        do {
            return try viewContext.fetch(request)
        } catch {
            print("Error fetching trades for rule: \(error)")
            return []
        }
    }

    func createTrade(
        stockName: String,
        stockCode: String?,
        tradeType: String,
        amount: Decimal,
        quantity: Int32,
        price: Decimal,
        tradeDate: Date,
        memo: String?,
        appliedRules: [RulePolicy]
    ) -> Trade {
        let trade = Trade(context: viewContext)
        trade.id = UUID()
        trade.stockName = stockName
        trade.stockCode = stockCode
        trade.tradeType = tradeType
        trade.amount = NSDecimalNumber(decimal: amount)
        trade.quantity = quantity
        trade.price = NSDecimalNumber(decimal: price)
        trade.tradeDate = tradeDate
        trade.memo = memo
        trade.createdAt = Date()
        trade.updatedAt = Date()
        trade.appliedRules = NSSet(array: appliedRules)

        save()
        return trade
    }

    func updateTrade(_ trade: Trade) {
        trade.updatedAt = Date()
        save()
    }

    func deleteTrade(_ trade: Trade) {
        viewContext.delete(trade)
        save()
    }

    func calculateTotalProfit() -> Decimal {
        let trades = fetchAllTrades()
        var total: Decimal = 0

        for trade in trades {
            if trade.tradeType == TradeType.sell.rawValue {
                total += (trade.amount as Decimal? ?? 0)
            } else if trade.tradeType == TradeType.buy.rawValue {
                // Check if purchase has sale info
                if trade.saleDate != nil, let saleAmount = trade.saleAmount as Decimal?, saleAmount > 0 {
                    // Calculate profit from integrated sale info
                    let buyAmount = trade.amount as Decimal? ?? 0
                    total += (saleAmount - buyAmount)
                } else {
                    // No sale info, subtract purchase amount
                    total -= (trade.amount as Decimal? ?? 0)
                }
            }
        }

        return total
    }

    // Analysis methods for a specific rule
    func calculateProfitForRule(_ rule: RulePolicy) -> Decimal {
        let trades = fetchTradesForRule(rule)
        let violatedTrades = Set(rule.violatedTradesArray)
        var total: Decimal = 0

        for trade in trades {
            var profit: Decimal = 0

            if trade.tradeType == TradeType.profitLoss.rawValue {
                // Profit/Loss type: profit/loss is recorded in saleAmount
                profit = (trade.saleAmount as Decimal? ?? 0)
            } else if trade.tradeType == TradeType.sell.rawValue {
                profit = (trade.amount as Decimal? ?? 0)
            } else if trade.tradeType == TradeType.buy.rawValue {
                // Check if purchase has sale info
                if trade.saleDate != nil, let saleAmount = trade.saleAmount as Decimal?, saleAmount > 0 {
                    // Calculate profit from integrated sale info
                    let buyAmount = trade.amount as Decimal? ?? 0
                    profit = (saleAmount - buyAmount)
                } else {
                    // No sale info, subtract purchase amount
                    profit = -(trade.amount as Decimal? ?? 0)
                }
            }

            // For violated rules, reverse the profit/loss
            if violatedTrades.contains(trade) {
                profit = -profit
            }

            total += profit
        }

        return total
    }

    func getTotalInvestedForRule(_ rule: RulePolicy) -> Decimal {
        let trades = fetchTradesForRule(rule)
        var total: Decimal = 0

        for trade in trades {
            if trade.tradeType == TradeType.buy.rawValue {
                total += (trade.amount as Decimal? ?? 0)
            }
        }

        return total
    }

    func getTotalReturnedForRule(_ rule: RulePolicy) -> Decimal {
        let trades = fetchTradesForRule(rule)
        var total: Decimal = 0

        for trade in trades {
            if trade.tradeType == TradeType.sell.rawValue {
                total += (trade.amount as Decimal? ?? 0)
            } else if trade.tradeType == TradeType.buy.rawValue && trade.saleDate != nil {
                // Add integrated sale amount from purchase trade
                total += (trade.saleAmount as Decimal? ?? 0)
            }
        }

        return total
    }

    func getTradeCountsByTypeForRule(_ rule: RulePolicy) -> (buys: Int, sells: Int) {
        let trades = fetchTradesForRule(rule)
        var buyCount = 0
        var sellCount = 0

        for trade in trades {
            if trade.tradeType == TradeType.buy.rawValue {
                buyCount += 1
            } else if trade.tradeType == TradeType.sell.rawValue {
                sellCount += 1
            }
        }

        return (buyCount, sellCount)
    }

    func getSuccessRateForRule(_ rule: RulePolicy) -> Double {
        let totalInvested = getTotalInvestedForRule(rule)
        let totalReturned = getTotalReturnedForRule(rule)

        if totalInvested == 0 {
            return 0
        }

        let profit = totalReturned - totalInvested
        let returnRate = (Double(truncating: profit as NSDecimalNumber) / Double(truncating: totalInvested as NSDecimalNumber)) * 100

        return returnRate
    }

    private func save() {
        PersistenceController.shared.save()
    }
}
