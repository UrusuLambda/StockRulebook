//
//  RuleAddMethodSelectorView.swift
//  StockRulebook
//
//  Created by ThothChildren on 2025/10/26.
//

import SwiftUI

struct PresetRuleSelectorView: View {
    @Environment(\.dismiss) var dismiss
    @StateObject private var ruleRepository = RulePolicyRepository()

    var autoPinOnCreate: Bool = false

    enum Mode {
        case select  // 選ぶだけ
        case edit    // 編集する
        case create  // 新規作成
    }

    @State private var mode: Mode = .select
    @State private var searchText = ""
    @State private var selectedCategory = NSLocalizedString("すべて", comment: "")
    @State private var selectedPreset: PolicyData? = nil
    @State private var saveAction: (() -> Void)? = nil

    var categories: [String] {
        var cats = [NSLocalizedString("すべて", comment: "")]
        cats.append(contentsOf: Set(PresetPolicies.policies.map { $0.category }).sorted())
        return cats
    }

    var filteredPolicies: [PolicyData] {
        let categoryFiltered = selectedCategory == NSLocalizedString("すべて", comment: "")
            ? PresetPolicies.policies
            : PresetPolicies.policies.filter { $0.category == selectedCategory }

        if searchText.isEmpty {
            return categoryFiltered
        } else {
            return categoryFiltered.filter {
                $0.title.localizedCaseInsensitiveContains(searchText) ||
                $0.description.localizedCaseInsensitiveContains(searchText)
            }
        }
    }

    var body: some View {
        VStack(spacing: 0) {
            // Header
            HStack {
                Button(action: { dismiss() }) {
                    Image(systemName: "xmark")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(.gray.opacity(0.6))
                }

                Spacer()

                Text(NSLocalizedString("ルールを追加", comment: ""))
                    .font(.system(size: 18, weight: .semibold))
                    .tracking(0.5)

                Spacer()

                if mode == .create {
                    Button(action: {
                        saveAction?()
                        dismiss()
                    }) {
                        Text(NSLocalizedString("保存", comment: ""))
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.blue)
                    }
                } else {
                    // Placeholder for symmetry
                    Image(systemName: "xmark")
                        .font(.system(size: 18, weight: .medium))
                        .opacity(0)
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

            // Mode toggle - 3 tabs
            HStack(spacing: 0) {
                ModeToggleButton(
                    title: NSLocalizedString("そのまま追加", comment: ""),
                    icon: "checkmark.circle.fill",
                    isSelected: mode == .select
                ) {
                    mode = .select
                }

                ModeToggleButton(
                    title: NSLocalizedString("編集して追加", comment: ""),
                    icon: "pencil.circle.fill",
                    isSelected: mode == .edit
                ) {
                    mode = .edit
                }

                ModeToggleButton(
                    title: NSLocalizedString("新規作成", comment: ""),
                    icon: "square.and.pencil",
                    isSelected: mode == .create
                ) {
                    mode = .create
                }
            }
            .background(Color.gray.opacity(0.05))
            .cornerRadius(10)
            .padding(.horizontal, 20)
            .padding(.top, 16)

            // Search bar and category filter (only for preset modes)
            if mode != .create {
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray.opacity(0.5))

                    TextField(NSLocalizedString("ルールを検索", comment: ""), text: $searchText)
                        .font(.system(size: 16))

                    if !searchText.isEmpty {
                        Button(action: {
                            searchText = ""
                        }) {
                            Image(systemName: "xmark.circle.fill")
                                .foregroundColor(.gray.opacity(0.5))
                        }
                    }
                }
                .padding(12)
                .background(Color.gray.opacity(0.05))
                .cornerRadius(10)
                .padding(.horizontal, 20)
                .padding(.top, 16)

                // Category filter
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        ForEach(categories, id: \.self) { category in
                            CategoryFilterChip(
                                title: NSLocalizedString(category, comment: ""),
                                isSelected: selectedCategory == category
                            )
                            .onTapGesture {
                                selectedCategory = category
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                }
                .padding(.top, 16)
            }

            // Content based on mode
            if mode == .create {
                // Show new rule creation form
                AddRuleView(autoPinOnCreate: autoPinOnCreate, showHeader: false, onSaveBinding: $saveAction)
            } else {
                // Show preset list
                ScrollView {
                    LazyVStack(spacing: 14) {
                        ForEach(filteredPolicies, id: \.title) { policy in
                            PresetPolicyCard(policy: policy, mode: mode)
                                .onTapGesture {
                                    if mode == .select {
                                        // 直接追加
                                        let rule = ruleRepository.createRule(
                                            title: policy.title,
                                            description: policy.description,
                                            category: policy.category,
                                            ruleType: NSLocalizedString("考え方", comment: ""),
                                            isPreset: true
                                        )
                                        if autoPinOnCreate {
                                            ruleRepository.togglePinned(rule)
                                        }
                                        dismiss()
                                    } else {
                                        // 編集モードで開く
                                        selectedPreset = policy
                                    }
                                }
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                    .padding(.bottom, 40)
                }
            }
        }
        .background(Color.white)
        .fullScreenCover(item: $selectedPreset) { preset in
            EditPresetRuleView(preset: preset, autoPinOnCreate: autoPinOnCreate)
                .onDisappear {
                    dismiss()
                }
        }
    }
}

struct ModeToggleButton: View {
    let title: String
    let icon: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                Image(systemName: icon)
                    .font(.system(size: 13, weight: .medium))

                Text(title)
                    .font(.system(size: 14, weight: isSelected ? .semibold : .regular))
                    .tracking(0.3)
            }
            .foregroundColor(isSelected ? .blue : .gray.opacity(0.6))
            .padding(.vertical, 10)
            .frame(maxWidth: .infinity)
            .background(
                isSelected
                    ? LinearGradient(
                        colors: [Color.blue.opacity(0.1), Color.blue.opacity(0.05)],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                    : LinearGradient(
                        colors: [Color.clear],
                        startPoint: .top,
                        endPoint: .bottom
                    )
            )
            .cornerRadius(8)
        }
    }
}

struct CategoryFilterChip: View {
    let title: String
    let isSelected: Bool

    var body: some View {
        Text(title)
            .font(.system(size: 14, weight: isSelected ? .semibold : .regular))
            .tracking(0.3)
            .foregroundColor(isSelected ? .white : .gray.opacity(0.7))
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(
                isSelected
                    ? LinearGradient(
                        colors: [Color.blue.opacity(0.9), Color.blue.opacity(0.7)],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                    : LinearGradient(
                        colors: [Color.gray.opacity(0.1), Color.gray.opacity(0.08)],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
            )
            .cornerRadius(16)
            .shadow(color: isSelected ? Color.blue.opacity(0.2) : Color.clear, radius: 4, x: 0, y: 2)
    }
}

struct PresetPolicyCard: View {
    let policy: PolicyData
    let mode: PresetRuleSelectorView.Mode

    var body: some View {
        HStack(spacing: 0) {
            Rectangle()
                .fill(Color.blue.opacity(0.6))
                .frame(width: 4)

            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text(NSLocalizedString(policy.category, comment: ""))
                        .font(.system(size: 12, weight: .medium))
                        .tracking(0.3)
                        .foregroundColor(.blue.opacity(0.7))

                    Spacer()

                    if mode == .edit {
                        Image(systemName: "pencil")
                            .font(.system(size: 12))
                            .foregroundColor(.gray.opacity(0.5))
                    } else {
                        Image(systemName: "plus.circle.fill")
                            .font(.system(size: 12))
                            .foregroundColor(.blue.opacity(0.7))
                    }
                }

                Text(policy.title)
                    .font(.system(size: 17, weight: .semibold))
                    .tracking(0.3)
                    .foregroundColor(.black)

                Text(policy.description)
                    .font(.system(size: 14))
                    .tracking(0.3)
                    .foregroundColor(.gray.opacity(0.7))
                    .lineSpacing(2)
                    .lineLimit(2)
            }
            .padding(16)
        }
        .background(Color.white)
        .cornerRadius(10)
        .shadow(color: Color.black.opacity(0.04), radius: 8, x: 0, y: 2)
    }
}

struct EditPresetRuleView: View {
    @Environment(\.dismiss) var dismiss
    @StateObject private var ruleRepository = RulePolicyRepository()

    let preset: PolicyData
    var autoPinOnCreate: Bool = false

    @State private var title = ""
    @State private var ruleDescription = ""
    @State private var category = ""
    @State private var selectedTags: Set<String> = []
    @State private var showTagInput = false
    @State private var newTag = ""
    @State private var showCategorySelector = false

    var categories: [(name: String, icon: String)] {
        [
            (NSLocalizedString("テクニカル分析", comment: ""), "chart.line.uptrend.xyaxis"),
            (NSLocalizedString("ファンダメンタルズ", comment: ""), "building.columns"),
            (NSLocalizedString("アノマリー", comment: ""), "sparkles"),
            (NSLocalizedString("リスク管理", comment: ""), "shield.checkered"),
            (NSLocalizedString("成長株", comment: ""), "chart.bar.xaxis.ascending.badge.clock"),
            (NSLocalizedString("バリュー株", comment: ""), "tag"),
            (NSLocalizedString("株主優待・配当", comment: ""), "gift"),
            (NSLocalizedString("イベントドリブン", comment: ""), "calendar.badge.clock"),
            (NSLocalizedString("セクター戦略", comment: ""), "square.grid.2x2"),
            (NSLocalizedString("モメンタム", comment: ""), "flame"),
            (NSLocalizedString("逆張り", comment: ""), "arrow.triangle.2.circlepath"),
            (NSLocalizedString("スイングトレード", comment: ""), "waveform.path.ecg"),
            (NSLocalizedString("長期投資", comment: ""), "clock.arrow.circlepath"),
            (NSLocalizedString("小型株", comment: ""), "s.square"),
            (NSLocalizedString("大型株", comment: ""), "l.square"),
            (NSLocalizedString("テーマ株", comment: ""), "lightbulb.max"),
            (NSLocalizedString("投資手法", comment: ""), "brain.head.profile"),
            (NSLocalizedString("その他", comment: ""), "ellipsis.circle")
        ]
    }

    var body: some View {
        ZStack {
            Color.white.ignoresSafeArea()

            VStack(spacing: 0) {
                HStack {
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark")
                            .font(.system(size: 18, weight: .medium))
                            .foregroundColor(.gray.opacity(0.6))
                    }

                    Spacer()

                    Text(NSLocalizedString("ルールを編集", comment: ""))
                        .font(.system(size: 18, weight: .semibold))
                        .tracking(0.5)

                    Spacer()

                    Button(action: { saveRule() }) {
                        Text(NSLocalizedString("保存", comment: ""))
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(canSave ? .blue : .gray.opacity(0.4))
                    }
                    .disabled(!canSave)
                }
                .padding()
                .background(Color.white)
                .overlay(
                    Rectangle()
                        .frame(height: 1)
                        .foregroundColor(Color.gray.opacity(0.1)),
                    alignment: .bottom
                )

                ScrollView {
                    VStack(spacing: 24) {
                        Image(systemName: "lightbulb.fill")
                            .font(.system(size: 56, weight: .thin))
                            .foregroundColor(.blue.opacity(0.3))
                            .padding(.top, 20)

                        VStack(spacing: 20) {
                            StylishTextField(
                                label: NSLocalizedString("タイトル", comment: ""),
                                text: $title,
                                placeholder: NSLocalizedString("例: RSI30以下で買い", comment: "")
                            )

                            VStack(alignment: .leading, spacing: 10) {
                                Text(NSLocalizedString("カテゴリー", comment: ""))
                                    .font(.system(size: 13, weight: .medium))
                                    .foregroundColor(.gray.opacity(0.7))
                                    .tracking(0.5)

                                Button(action: { showCategorySelector = true }) {
                                    HStack(spacing: 12) {
                                        if let categoryData = categories.first(where: { $0.name == category }) {
                                            Image(systemName: categoryData.icon)
                                                .font(.system(size: 18))
                                                .foregroundColor(.blue.opacity(0.7))
                                        }

                                        Text(NSLocalizedString(category, comment: ""))
                                            .font(.system(size: 16, weight: .regular))
                                            .foregroundColor(.black)
                                            .tracking(0.3)

                                        Spacer()

                                        Image(systemName: "chevron.right")
                                            .font(.system(size: 12, weight: .medium))
                                            .foregroundColor(.gray.opacity(0.4))
                                    }
                                    .padding()
                                    .background(Color.white)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 10)
                                            .stroke(Color.gray.opacity(0.15), lineWidth: 1.5)
                                    )
                                    .cornerRadius(10)
                                }
                            }

                            StylishTextEditor(
                                label: NSLocalizedString("説明", comment: ""),
                                text: $ruleDescription,
                                placeholder: NSLocalizedString("ルールの詳細を記入...", comment: ""),
                                minHeight: 150
                            )

                            VStack(alignment: .leading, spacing: 10) {
                                Text(NSLocalizedString("タグ（任意）", comment: ""))
                                    .font(.system(size: 13, weight: .medium))
                                    .foregroundColor(.gray.opacity(0.7))
                                    .tracking(0.5)

                                FlowLayout(spacing: 8) {
                                    ForEach(Array(selectedTags), id: \.self) { tag in
                                        TagChip(tag: tag) {
                                            selectedTags.remove(tag)
                                        }
                                    }

                                    Button(action: { showTagInput = true }) {
                                        HStack(spacing: 4) {
                                            Image(systemName: "plus")
                                                .font(.system(size: 12))
                                            Text(NSLocalizedString("タグを追加", comment: ""))
                                                .font(.system(size: 13))
                                        }
                                        .foregroundColor(.blue.opacity(0.7))
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 6)
                                        .background(Color.blue.opacity(0.05))
                                        .cornerRadius(16)
                                    }
                                }
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.bottom, 40)
                    }
                }
            }
        }
        .alert(NSLocalizedString("タグを追加", comment: ""), isPresented: $showTagInput) {
            TextField(NSLocalizedString("タグ名", comment: ""), text: $newTag)
            Button(NSLocalizedString("キャンセル", comment: ""), role: .cancel) {}
            Button(NSLocalizedString("追加", comment: "")) {
                if !newTag.isEmpty {
                    selectedTags.insert(newTag)
                    newTag = ""
                }
            }
        }
        .fullScreenCover(isPresented: $showCategorySelector) {
            CategorySelectorView(selectedCategory: $category, categories: categories)
        }
        .onAppear {
            title = preset.title
            ruleDescription = preset.description
            category = preset.category
        }
    }

    private var canSave: Bool {
        !title.isEmpty
    }

    private func saveRule() {
        let rule = ruleRepository.createRule(
            title: title,
            description: ruleDescription,
            category: category,
            ruleType: NSLocalizedString("考え方", comment: ""),
            isPreset: true
        )
        if autoPinOnCreate {
            ruleRepository.togglePinned(rule)
        }
        dismiss()
    }
}
