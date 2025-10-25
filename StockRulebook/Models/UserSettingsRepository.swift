//
//  UserSettingsRepository.swift
//  StockRulebook
//
//  Created by ThothChildren on 2025/10/25.
//

import CoreData
import Foundation

class UserSettingsRepository: ObservableObject {
    private let viewContext: NSManagedObjectContext

    init(context: NSManagedObjectContext = PersistenceController.shared.container.viewContext) {
        self.viewContext = context
    }

    func getOrCreateSettings() -> UserSettings {
        let request: NSFetchRequest<UserSettings> = UserSettings.fetchRequest()

        do {
            let settings = try viewContext.fetch(request)
            if let first = settings.first {
                return first
            } else {
                return createSettings()
            }
        } catch {
            print("Error fetching settings: \(error)")
            return createSettings()
        }
    }

    private func createSettings() -> UserSettings {
        let settings = UserSettings(context: viewContext)
        settings.id = UUID()
        settings.hasCompletedTutorial = false
        settings.createdAt = Date()
        settings.updatedAt = Date()
        save()
        return settings
    }

    func completeTutorial() {
        let settings = getOrCreateSettings()
        settings.hasCompletedTutorial = true
        settings.updatedAt = Date()
        save()
    }

    func updateInvestmentStyle(_ style: String) {
        let settings = getOrCreateSettings()
        settings.investmentStyle = style
        settings.updatedAt = Date()
        save()
    }

    private func save() {
        PersistenceController.shared.save()
    }
}
