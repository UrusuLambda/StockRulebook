//
//  RulePolicyRepository.swift
//  StockRulebook
//
//  Created by ThothChildren on 2025/10/25.
//

import CoreData
import Foundation

class RulePolicyRepository: ObservableObject {
    private let viewContext: NSManagedObjectContext

    init(context: NSManagedObjectContext = PersistenceController.shared.container.viewContext) {
        self.viewContext = context
    }

    func fetchAllRules() -> [RulePolicy] {
        let request: NSFetchRequest<RulePolicy> = RulePolicy.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(keyPath: \RulePolicy.createdAt, ascending: false)]

        do {
            return try viewContext.fetch(request)
        } catch {
            print("Error fetching rules: \(error)")
            return []
        }
    }

    func fetchActiveRules() -> [RulePolicy] {
        let request: NSFetchRequest<RulePolicy> = RulePolicy.fetchRequest()
        request.predicate = NSPredicate(format: "isActive == YES AND isFailed == NO")
        request.sortDescriptors = [NSSortDescriptor(keyPath: \RulePolicy.createdAt, ascending: false)]

        do {
            return try viewContext.fetch(request)
        } catch {
            print("Error fetching active rules: \(error)")
            return []
        }
    }

    func fetchFailedRules() -> [RulePolicy] {
        let request: NSFetchRequest<RulePolicy> = RulePolicy.fetchRequest()
        request.predicate = NSPredicate(format: "isFailed == YES")
        request.sortDescriptors = [NSSortDescriptor(keyPath: \RulePolicy.updatedAt, ascending: false)]

        do {
            return try viewContext.fetch(request)
        } catch {
            print("Error fetching failed rules: \(error)")
            return []
        }
    }

    func searchRules(query: String) -> [RulePolicy] {
        let request: NSFetchRequest<RulePolicy> = RulePolicy.fetchRequest()
        if !query.isEmpty {
            request.predicate = NSPredicate(format: "title CONTAINS[cd] %@ OR ruleDescription CONTAINS[cd] %@ OR category CONTAINS[cd] %@", query, query, query)
        }
        request.sortDescriptors = [NSSortDescriptor(keyPath: \RulePolicy.title, ascending: true)]

        do {
            return try viewContext.fetch(request)
        } catch {
            print("Error searching rules: \(error)")
            return []
        }
    }

    func createRule(title: String, description: String, category: String, ruleType: String = NSLocalizedString("ルール", comment: "Default rule type"), isPreset: Bool = false) -> RulePolicy {
        let rule = RulePolicy(context: viewContext)
        rule.id = UUID()
        rule.title = title
        rule.ruleDescription = description
        rule.category = category
        rule.ruleType = ruleType
        rule.isPinned = false
        rule.isActive = true
        rule.isFailed = false
        rule.isPreset = isPreset
        rule.createdAt = Date()
        rule.updatedAt = Date()

        save()
        return rule
    }

    func updateRule(_ rule: RulePolicy) {
        rule.updatedAt = Date()
        save()
    }

    func deleteRule(_ rule: RulePolicy) {
        viewContext.delete(rule)
        save()
    }

    func toggleActive(_ rule: RulePolicy) {
        rule.isActive.toggle()
        rule.updatedAt = Date()
        save()
    }

    func markAsFailed(_ rule: RulePolicy) {
        rule.isFailed = true
        rule.isActive = false
        rule.updatedAt = Date()
        save()
    }

    func togglePinned(_ rule: RulePolicy) {
        rule.isPinned.toggle()
        rule.updatedAt = Date()
        save()
    }

    func updateRuleType(_ rule: RulePolicy, type: String) {
        rule.ruleType = type
        rule.updatedAt = Date()
        save()
    }

    private func save() {
        PersistenceController.shared.save()
    }
}
