//
//  StockRulebookApp.swift
//  StockRulebook
//
//  Created by ThothChildren on 2025/10/25.
//

import SwiftUI

@main
struct StockRulebookApp: App {
    let persistenceController = PersistenceController.shared
    @State private var isOnboardingComplete = false
    @State private var isLoading = true

    var body: some Scene {
        WindowGroup {
            ZStack {
                if isLoading {
                    Color.white.ignoresSafeArea()
                    ProgressView()
                        .scaleEffect(1.5)
                } else if !isOnboardingComplete {
                    OnboardingView(isOnboardingComplete: $isOnboardingComplete)
                        .environment(\.managedObjectContext, persistenceController.container.viewContext)
                } else {
                    ContentView()
                        .environment(\.managedObjectContext, persistenceController.container.viewContext)
                }
            }
            .onAppear {
                initializeApp()
            }
        }
    }

    private func initializeApp() {
        let context = persistenceController.container.viewContext
        let userSettingsRepository = UserSettingsRepository(context: context)
        let ruleRepository = RulePolicyRepository(context: context)

        // RevenueCatの初期化
        RevenueCatManager.shared.configure()

        let settings = userSettingsRepository.getOrCreateSettings()

        // プリセットポリシーが未ロードの場合にロード
        let existingRules = ruleRepository.fetchAllRules()
        if existingRules.isEmpty {
            PresetPolicies.loadPresetPolicies(using: ruleRepository)
        }

        // オンボーディング完了状態を確認
        isOnboardingComplete = settings.hasCompletedTutorial

        // 通知権限をリクエストし、通知をスケジュール
        NotificationManager.shared.requestAuthorization { granted in
            if granted {
                // ピン留めされたルールを取得して通知をスケジュール
                let pinnedRules = ruleRepository.fetchAllRules().filter { $0.isPinned }
                NotificationManager.shared.scheduleDailyRuleReminder(rules: pinnedRules)
            }
        }

        // ローディング完了
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            isLoading = false
        }
    }
}
