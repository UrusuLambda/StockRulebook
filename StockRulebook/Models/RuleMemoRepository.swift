//
//  RuleMemoRepository.swift
//  StockRulebook
//
//  Created by ThothChildren on 2025/10/25.
//

import CoreData
import Foundation

class RuleMemoRepository: ObservableObject {
    private let viewContext: NSManagedObjectContext

    init(context: NSManagedObjectContext = PersistenceController.shared.container.viewContext) {
        self.viewContext = context
    }

    func fetchMemosForRule(_ rule: RulePolicy) -> [RuleMemo] {
        let request: NSFetchRequest<RuleMemo> = RuleMemo.fetchRequest()
        request.predicate = NSPredicate(format: "relatedRule == %@", rule)
        request.sortDescriptors = [NSSortDescriptor(keyPath: \RuleMemo.memoDate, ascending: false)]

        do {
            return try viewContext.fetch(request)
        } catch {
            print("Error fetching memos for rule: \(error)")
            return []
        }
    }

    func createMemo(content: String, memoDate: Date, rule: RulePolicy) -> RuleMemo {
        let memo = RuleMemo(context: viewContext)
        memo.id = UUID()
        memo.content = content
        memo.memoDate = memoDate
        memo.createdAt = Date()
        memo.updatedAt = Date()
        memo.relatedRule = rule

        save()
        return memo
    }

    func updateMemo(_ memo: RuleMemo) {
        memo.updatedAt = Date()
        save()
    }

    func deleteMemo(_ memo: RuleMemo) {
        viewContext.delete(memo)
        save()
    }

    private func save() {
        PersistenceController.shared.save()
    }
}
