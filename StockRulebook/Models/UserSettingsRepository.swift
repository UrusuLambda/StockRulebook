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

    func updateMonthlyFocus(_ focus: String) {
        let settings = getOrCreateSettings()
        settings.monthlyFocus = focus
        settings.updatedAt = Date()
        save()
    }

    func updateMarketSituation(_ situation: String) {
        let settings = getOrCreateSettings()
        settings.marketSituation = situation
        settings.updatedAt = Date()
        save()
    }

    func updateCodeTitle(_ title: String) {
        let settings = getOrCreateSettings()
        // Core Data needs to regenerate - temporarily use setValue
        settings.setValue(title, forKey: "codeTitle")
        settings.updatedAt = Date()
        save()
    }

    func getSettings() -> UserSettings? {
        let request: NSFetchRequest<UserSettings> = UserSettings.fetchRequest()

        do {
            let settings = try viewContext.fetch(request)
            return settings.first
        } catch {
            print("Error fetching settings: \(error)")
            return nil
        }
    }

    private func save() {
        PersistenceController.shared.save()
    }
}
