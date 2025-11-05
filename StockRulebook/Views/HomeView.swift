//
//  HomeView.swift
//  StockRulebook
//
//  Created by ThothChildren on 2025/10/26.
//

import SwiftUI

struct HomeView: View {
    @StateObject private var ruleRepository = RulePolicyRepository()
    @StateObject private var userSettingsRepository = UserSettingsRepository()

    @State private var pinnedPolicies: [RulePolicy] = []
    @State private var monthlyFocus = ""
    @State private var marketSituation = ""
    @State private var showEditMonthlyFocus = false
    @State private var showEditMarketSituation = false
    @State private var selectedPolicy: RulePolicy?
    @State private var showAddRule = false
    @State private var codeTitle = ""
    @State private var showEditCodeTitle = false

    var body: some View {
        GeometryReader { geometry in
            ScrollView {
                VStack(spacing: 0) {
                    // Core Philosophy Section - Screen Center
                    VStack(spacing: 0) {
                        if pinnedPolicies.isEmpty {
                            // Empty state
                            VStack(spacing: 32) {
                                Text(NSLocalizedString("掟", comment: ""))
                                    .font(.system(size: 15, weight: .bold))
                                    .foregroundColor(.black)
                                    .tracking(6)
                                    .textCase(.uppercase)
                                
                                Text(NSLocalizedString("ピン留めされたルールがありません", comment: ""))
                                    .font(.system(size: 14, weight: .regular))
                                    .foregroundColor(.gray.opacity(0.5))
                                    .tracking(0.5)
                                
                                Button(action: {
                                    showAddRule = true
                                }) {
                                    Text(NSLocalizedString("ルールを追加", comment: ""))
                                        .font(.system(size: 14, weight: .medium))
                                        .foregroundColor(.black)
                                        .padding(.horizontal, 24)
                                        .padding(.vertical, 12)
                                        .overlay(
                                            Rectangle()
                                                .stroke(Color.black.opacity(0.2), lineWidth: 1)
                                        )
                                }
                            }
                            .frame(height: geometry.size.height)
                            .frame(maxWidth: .infinity)
                        } else {
                            VStack(spacing: 0) {
                                Spacer()
                                    .frame(height: max(80, (geometry.size.height - 500) / 2))
                                
                                VStack(spacing: 48) {
                                    Button(action: {
                                        showEditCodeTitle = true
                                    }) {
                                        Text(codeTitle.isEmpty ? NSLocalizedString("掟", comment: "") : codeTitle)
                                            .font(.system(size: 20, weight: .bold))
                                            .foregroundColor(.black)
                                            .tracking(6)
                                            .textCase(.uppercase)
                                    }
                                    .buttonStyle(PlainButtonStyle())
                                    
                                    VStack(spacing: 0) {
                                        // Single container for all rules
                                        VStack(alignment: .leading, spacing: 0) {
                                            // Accent line at top
                                            Rectangle()
                                                .fill(Color.black)
                                                .frame(width: 40, height: 2)
                                                .padding(.bottom, 24)
                                            
                                            // Rules list
                                            VStack(alignment: .leading, spacing: 20) {
                                                ForEach(Array(pinnedPolicies.enumerated()), id: \.element.id) { index, policy in
                                                    Button(action: {
                                                        selectedPolicy = policy
                                                    }) {
                                                        Text("\(index + 1). \(policy.title ?? "")")
                                                            .font(.system(size: 22, weight: .bold))
                                                            .foregroundColor(.black)
                                                            .tracking(0.5)
                                                            .lineSpacing(8)
                                                            .frame(maxWidth: .infinity, alignment: .leading)
                                                    }
                                                    .buttonStyle(PlainButtonStyle())
                                                    
                                                    if index < pinnedPolicies.count - 1 {
                                                        Divider()
                                                            .padding(.vertical, 4)
                                                    }
                                                }
                                            }
                                        }
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                        .padding(24)
                                        .background(
                                            Rectangle()
                                                .fill(Color.white)
                                                .overlay(
                                                    Rectangle()
                                                        .stroke(Color.black.opacity(0.1), lineWidth: 1)
                                                )
                                        )
                                        .padding(.horizontal, 24)
                                        
                                        // Add button
                                        Button(action: {
                                            showAddRule = true
                                        }) {
                                            HStack(spacing: 8) {
                                                Image(systemName: "plus")
                                                    .font(.system(size: 14, weight: .medium))
                                                Text(NSLocalizedString("掟を追加", comment: ""))
                                                    .font(.system(size: 14, weight: .medium))
                                            }
                                            .foregroundColor(.gray.opacity(0.6))
                                            .padding(.horizontal, 24)
                                            .padding(.vertical, 12)
                                            .overlay(
                                                Rectangle()
                                                    .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                                            )
                                        }
                                        .padding(.horizontal, 24)
                                        .padding(.top, 24)
                                    }
                                }
                                .padding(.bottom, 120)
                            }
                        }
                        
                        // Temporal Section - Below scroll
                        VStack(spacing: 24) {
                            Rectangle()
                                .fill(Color.black.opacity(0.1))
                                .frame(height: 1)
                                .padding(.horizontal, 24)
                                .padding(.vertical, 40)
                            
                            // Monthly Focus
                            SectionCard(
                                title: NSLocalizedString("今月の方針", comment: ""),
                                content: monthlyFocus.isEmpty ? NSLocalizedString("タップして今月の方針を設定", comment: "") : monthlyFocus,
                                isEmpty: monthlyFocus.isEmpty
                            ) {
                                showEditMonthlyFocus = true
                            }
                            
                            // Market Situation
                            SectionCard(
                                title: NSLocalizedString("市況認識", comment: ""),
                                content: marketSituation.isEmpty ? NSLocalizedString("タップして市況認識を記録", comment: "") : marketSituation,
                                isEmpty: marketSituation.isEmpty
                            ) {
                                showEditMarketSituation = true
                            }
                        }
                        .padding(.horizontal, 24)
                        .padding(.bottom, 100)
                    }
                }
                .background(Color.white.ignoresSafeArea())
            }
            .onAppear {
                loadData()
            }
            .sheet(isPresented: $showEditMonthlyFocus) {
                EditTextView(
                    title: NSLocalizedString("今月の重点", comment: ""),
                    text: $monthlyFocus,
                    placeholder: NSLocalizedString("例: 損切りを徹底する、高PER銘柄を避ける", comment: "")
                ) {
                    userSettingsRepository.updateMonthlyFocus(monthlyFocus)
                }
            }
            .sheet(isPresented: $showEditMarketSituation) {
                EditTextView(
                    title: NSLocalizedString("市況への考え方", comment: ""),
                    text: $marketSituation,
                    placeholder: NSLocalizedString("例: 相場は過熱気味。慎重に、現金比率を高めに", comment: "")
                ) {
                    userSettingsRepository.updateMarketSituation(marketSituation)
                }
            }
            .fullScreenCover(item: $selectedPolicy) { policy in
                RuleDetailView(rule: policy)
                    .onDisappear {
                        loadData()
                    }
            }
            .fullScreenCover(isPresented: $showAddRule) {
                PresetRuleSelectorView(autoPinOnCreate: true)
                    .onDisappear {
                        loadData()
                    }
            }
            .sheet(isPresented: $showEditCodeTitle) {
                EditTextView(
                    title: NSLocalizedString("掟", comment: ""),
                    text: $codeTitle,
                    placeholder: NSLocalizedString("例: 掟", comment: "")
                ) {
                    userSettingsRepository.updateCodeTitle(codeTitle)
                }
            }
        }
    }

    private func loadData() {
        let allRules = ruleRepository.fetchAllRules()
        pinnedPolicies = allRules.filter { $0.isPinned }

        let settings = userSettingsRepository.getSettings()
        monthlyFocus = settings?.monthlyFocus ?? ""
        marketSituation = settings?.marketSituation ?? ""
        // Core Data needs to regenerate - temporarily use empty string
        if let codeTitleValue = settings?.value(forKey: "codeTitle") as? String {
            codeTitle = codeTitleValue
        }

        // Update notification with current pinned rules
        NotificationManager.shared.scheduleDailyRuleReminder(rules: pinnedPolicies)
    }

    private func currentDateString() -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale.current
        formatter.dateStyle = .medium
        formatter.timeStyle = .none

        // If Japanese, use custom format
        if Locale.current.language.languageCode?.identifier == "ja" {
            formatter.dateFormat = "M月d日（EEEE）"
        } else {
            formatter.dateFormat = "EEEE, MMM d"
        }
        return formatter.string(from: Date())
    }
}

struct SectionCard: View {
    let title: String
    let content: String
    let isEmpty: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Text(title)
                        .font(.system(size: 11, weight: .medium))
                        .foregroundColor(.gray.opacity(0.5))
                        .tracking(1.5)
                        .textCase(.uppercase)

                    Spacer()

                    Image(systemName: "square.and.pencil")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(.gray.opacity(0.3))
                }

                Text(content)
                    .font(.system(size: 15, weight: .regular))
                    .foregroundColor(isEmpty ? .gray.opacity(0.4) : .black)
                    .tracking(0.2)
                    .lineSpacing(6)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .multilineTextAlignment(.leading)
            }
            .padding(20)
            .background(
                Rectangle()
                    .fill(Color.white)
                    .overlay(
                        Rectangle()
                            .stroke(Color.black.opacity(0.1), lineWidth: 1)
                    )
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}

struct EditTextView: View {
    @Environment(\.dismiss) var dismiss
    @FocusState private var isTextEditorFocused: Bool

    let title: String
    @Binding var text: String
    let placeholder: String
    let onSave: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Button(action: { dismiss() }) {
                    Image(systemName: "xmark")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(.gray.opacity(0.6))
                }

                Spacer()

                Text(title)
                    .font(.system(size: 18, weight: .semibold))
                    .tracking(0.5)

                Spacer()

                Button(action: {
                    onSave()
                    dismiss()
                }) {
                    Text(NSLocalizedString("保存", comment: ""))
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.blue)
                }
            }
            .padding()
            .background(Color.white)
            .overlay(
                Rectangle()
                    .frame(height: 1)
                    .foregroundColor(Color.gray.opacity(0.1)),
                alignment: .bottom
            )

            ZStack(alignment: .topLeading) {
                TextEditor(text: $text)
                    .font(.system(size: 16))
                    .padding(12)
                    .background(Color.white)
                    .focused($isTextEditorFocused)

                if text.isEmpty {
                    Text(placeholder)
                        .font(.system(size: 16))
                        .foregroundColor(.gray.opacity(0.4))
                        .padding(.horizontal, 16)
                        .padding(.vertical, 20)
                        .allowsHitTesting(false)
                }
            }
            .background(Color.white)
        }
        .background(Color.white)
        .onAppear {
            // 画面表示時に自動的にフォーカス
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                isTextEditorFocused = true
            }
        }
    }
}
