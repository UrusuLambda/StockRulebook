//
//  CoreDataExtensions.swift
//  StockRulebook
//
//  Created by ThothChildren on 2025/10/27.
//

import Foundation
import CoreData

// Trade extension for tags and rules
extension Trade {
    var tags: [String] {
        get {
            guard let tagsString = tagsString, !tagsString.isEmpty else {
                return []
            }
            return tagsString.split(separator: ",").map { String($0).trimmingCharacters(in: .whitespaces) }
        }
        set {
            tagsString = newValue.joined(separator: ",")
        }
    }

    var appliedRulesArray: [RulePolicy] {
        return (appliedRules?.allObjects as? [RulePolicy]) ?? []
    }

    var violatedRulesArray: [RulePolicy] {
        return (violatedRules?.allObjects as? [RulePolicy]) ?? []
    }
}

// RulePolicy extension for trades
extension RulePolicy {
    var violatedTradesArray: [Trade] {
        return (violatedTrades?.allObjects as? [Trade]) ?? []
    }
}

// Reflection extension for tags
extension Reflection {
    var tags: [String] {
        get {
            guard let tagsString = tagsString, !tagsString.isEmpty else {
                return []
            }
            return tagsString.split(separator: ",").map { String($0).trimmingCharacters(in: .whitespaces) }
        }
        set {
            tagsString = newValue.joined(separator: ",")
        }
    }
}
