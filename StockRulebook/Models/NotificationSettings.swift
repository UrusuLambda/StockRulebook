//
//  NotificationSettings.swift
//  StockRulebook
//
//  Created by ThothChildren on 2025/10/26.
//

import Foundation

enum NotificationType: String, CaseIterable {
    case dailyRules = "掟確認"
    case monthlyFocus = "今月の方針"
    case marketSituation = "市況認識"
    case failedRules = "失敗ルールの振り返り"
    case tradeReminder = "取引記録の促し"
    case diaryReminder = "日記記録の促し"

    var localizedName: String {
        // Returns localized string using rawValue as key
        return NSLocalizedString(self.rawValue, comment: "Notification type name")
    }

    var defaultMessage: String {
        switch self {
        case .dailyRules:
            return NSLocalizedString("今日の掟を確認しましょう", comment: "Default notification message for daily rules")
        case .monthlyFocus:
            return NSLocalizedString("今月の方針を確認しましょう", comment: "Default notification message for monthly focus")
        case .marketSituation:
            return NSLocalizedString("市況認識を更新しましょう", comment: "Default notification message for market situation")
        case .failedRules:
            return NSLocalizedString("失敗から学びましょう", comment: "Default notification message for failed rules review")
        case .tradeReminder:
            return NSLocalizedString("今日の取引を記録しましょう", comment: "Default notification message for trade reminder")
        case .diaryReminder:
            return NSLocalizedString("今日の振り返りを記録しましょう", comment: "Default notification message for diary reminder")
        }
    }

    var icon: String {
        switch self {
        case .dailyRules:
            return "book.fill"
        case .monthlyFocus:
            return "calendar"
        case .marketSituation:
            return "chart.line.uptrend.xyaxis"
        case .failedRules:
            return "exclamationmark.triangle.fill"
        case .tradeReminder:
            return "yensign.circle.fill"
        case .diaryReminder:
            return "book.closed.fill"
        }
    }
}

enum NotificationFrequency: String, CaseIterable {
    case daily = "毎日"
    case weekdays = "平日のみ"
    case weekly = "毎週"
    case monthly = "毎月"

    var localizedName: String {
        // Returns localized string using rawValue as key
        return NSLocalizedString(self.rawValue, comment: "Notification frequency")
    }
}

struct NotificationSchedule: Codable, Identifiable, Equatable {
    var id = UUID()
    var type: String  // NotificationType.rawValue
    var isEnabled: Bool
    var frequency: String  // NotificationFrequency.rawValue
    var hour: Int
    var minute: Int
    var customMessage: String?
    var weekday: Int?  // 1-7 for weekly (1 = Sunday)
    var dayOfMonth: Int?  // 1-31 for monthly

    var notificationType: NotificationType? {
        NotificationType(rawValue: type)
    }

    var notificationFrequency: NotificationFrequency? {
        NotificationFrequency(rawValue: frequency)
    }

    var timeString: String {
        String(format: "%02d:%02d", hour, minute)
    }

    static func defaultSchedules() -> [NotificationSchedule] {
        return [
            NotificationSchedule(
                type: NotificationType.dailyRules.rawValue,
                isEnabled: true,
                frequency: NotificationFrequency.daily.rawValue,
                hour: 19,
                minute: 0
            ),
            NotificationSchedule(
                type: NotificationType.diaryReminder.rawValue,
                isEnabled: false,
                frequency: NotificationFrequency.weekdays.rawValue,
                hour: 21,
                minute: 0
            ),
            NotificationSchedule(
                type: NotificationType.monthlyFocus.rawValue,
                isEnabled: false,
                frequency: NotificationFrequency.monthly.rawValue,
                hour: 9,
                minute: 0,
                dayOfMonth: 1
            )
        ]
    }
}
