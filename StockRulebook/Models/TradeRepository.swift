//
//  TradeRepository.swift
//  StockRulebook
//
//  Created by ThothChildren on 2025/10/25.
//

import CoreData
import Foundation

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
            if trade.tradeType == "売却" {
                total += (trade.amount as Decimal? ?? 0)
            } else if trade.tradeType == "購入" {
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

            if trade.tradeType == "損益" {
                // 損益タイプ：saleAmountに損益が記録されている
                profit = (trade.saleAmount as Decimal? ?? 0)
            } else if trade.tradeType == "売却" {
                profit = (trade.amount as Decimal? ?? 0)
            } else if trade.tradeType == "購入" {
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

            // 違反ルールの場合、損益を反転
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
            if trade.tradeType == "購入" {
                total += (trade.amount as Decimal? ?? 0)
            }
        }

        return total
    }

    func getTotalReturnedForRule(_ rule: RulePolicy) -> Decimal {
        let trades = fetchTradesForRule(rule)
        var total: Decimal = 0

        for trade in trades {
            if trade.tradeType == "売却" {
                total += (trade.amount as Decimal? ?? 0)
            } else if trade.tradeType == "購入" && trade.saleDate != nil {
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
            if trade.tradeType == "購入" {
                buyCount += 1
            } else if trade.tradeType == "売却" {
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
