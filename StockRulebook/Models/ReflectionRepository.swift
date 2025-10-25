//
//  ReflectionRepository.swift
//  StockRulebook
//
//  Created by ThothChildren on 2025/10/25.
//

import CoreData
import Foundation

class ReflectionRepository: ObservableObject {
    private let viewContext: NSManagedObjectContext

    init(context: NSManagedObjectContext = PersistenceController.shared.container.viewContext) {
        self.viewContext = context
    }

    func fetchAllReflections() -> [Reflection] {
        let request: NSFetchRequest<Reflection> = Reflection.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(keyPath: \Reflection.reflectionDate, ascending: false)]

        do {
            return try viewContext.fetch(request)
        } catch {
            print("Error fetching reflections: \(error)")
            return []
        }
    }

    func createReflection(content: String, reflectionDate: Date, rule: RulePolicy? = nil, trade: Trade? = nil) -> Reflection {
        let reflection = Reflection(context: viewContext)
        reflection.id = UUID()
        reflection.content = content
        reflection.reflectionDate = reflectionDate
        reflection.relatedRule = rule
        reflection.relatedTrade = trade
        reflection.createdAt = Date()
        reflection.updatedAt = Date()

        save()
        return reflection
    }

    func updateReflection(_ reflection: Reflection) {
        reflection.updatedAt = Date()
        save()
    }

    func deleteReflection(_ reflection: Reflection) {
        viewContext.delete(reflection)
        save()
    }

    private func save() {
        PersistenceController.shared.save()
    }
}
