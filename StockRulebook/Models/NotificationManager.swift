//
//  NotificationManager.swift
//  StockRulebook
//
//  Created by ThothChildren on 2025/10/26.
//

import Foundation
import UserNotifications

class NotificationManager: ObservableObject {
    static let shared = NotificationManager()
    private let schedulesKey = "notificationSchedules"

    private init() {}

    func requestAuthorization(completion: @escaping (Bool) -> Void) {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { granted, error in
            if let error = error {
                print("通知許可エラー: \(error.localizedDescription)")
            }
            completion(granted)
        }
    }

    // MARK: - Schedule Management

    func saveSchedules(_ schedules: [NotificationSchedule]) {
        if let encoded = try? JSONEncoder().encode(schedules) {
            UserDefaults.standard.set(encoded, forKey: schedulesKey)
            refreshAllNotifications(schedules: schedules)
        }
    }

    func loadSchedules() -> [NotificationSchedule] {
        guard let data = UserDefaults.standard.data(forKey: schedulesKey),
              let schedules = try? JSONDecoder().decode([NotificationSchedule].self, from: data) else {
            return NotificationSchedule.defaultSchedules()
        }
        return schedules
    }

    func refreshAllNotifications(schedules: [NotificationSchedule]) {
        // Cancel all existing notifications
        UNUserNotificationCenter.current().removeAllPendingNotificationRequests()

        // Schedule enabled notifications
        for schedule in schedules where schedule.isEnabled {
            scheduleNotification(for: schedule)
        }
    }

    private func scheduleNotification(for schedule: NotificationSchedule) {
        guard let type = schedule.notificationType else { return }

        let content = UNMutableNotificationContent()
        content.title = type.localizedName
        content.body = schedule.customMessage ?? type.defaultMessage
        content.sound = .default

        var dateComponents = DateComponents()
        dateComponents.hour = schedule.hour
        dateComponents.minute = schedule.minute

        switch schedule.notificationFrequency {
        case .daily:
            // Repeats every day
            break

        case .weekdays:
            // Monday to Friday (2-6 in Calendar)
            // Schedule 5 separate notifications for each weekday
            for weekday in 2...6 {
                var components = dateComponents
                components.weekday = weekday
                let trigger = UNCalendarNotificationTrigger(dateMatching: components, repeats: true)
                let identifier = "\(schedule.id.uuidString)_\(weekday)"
                let request = UNNotificationRequest(identifier: identifier, content: content, trigger: trigger)
                UNUserNotificationCenter.current().add(request)
            }
            return

        case .weekly:
            if let weekday = schedule.weekday {
                dateComponents.weekday = weekday
            }

        case .monthly:
            if let day = schedule.dayOfMonth {
                dateComponents.day = day
            }

        case .none:
            break
        }

        let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
        let request = UNNotificationRequest(identifier: schedule.id.uuidString, content: content, trigger: trigger)

        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("通知スケジュールエラー: \(error.localizedDescription)")
            }
        }
    }

    // MARK: - Legacy Support

    func scheduleDailyRuleReminder(rules: [RulePolicy]) {
        // Kept for backward compatibility
        // This will be replaced by the new system
        var schedules = loadSchedules()
        if let index = schedules.firstIndex(where: { $0.type == NotificationType.dailyRules.rawValue }) {
            schedules[index].isEnabled = !rules.isEmpty
            saveSchedules(schedules)
        }
    }

    func cancelDailyRuleReminder() {
        var schedules = loadSchedules()
        if let index = schedules.firstIndex(where: { $0.type == NotificationType.dailyRules.rawValue }) {
            schedules[index].isEnabled = false
            saveSchedules(schedules)
        }
    }
}
