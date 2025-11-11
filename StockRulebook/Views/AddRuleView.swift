//
//  AddRuleView.swift
//  StockRulebook
//
//  Created by ThothChildren on 2025/10/25.
//

import SwiftUI

struct AddRuleView: View {
    @Environment(\.dismiss) var dismiss
    @StateObject private var ruleRepository = RulePolicyRepository()

    var autoPinOnCreate: Bool = false
    var showHeader: Bool = true
    var onSaveBinding: Binding<(() -> Void)?>? = nil

    @State private var title = ""
    @State private var ruleDescription = ""
    @State private var category = NSLocalizedString("テクニカル分析", comment: "")
    @State private var ruleType = NSLocalizedString("考え方", comment: "")
    @State private var selectedTags: Set<String> = []
    @State private var showTagInput = false
    @State private var newTag = ""
    @State private var showCategorySelector = false

    let categories: [(name: String, icon: String)] = [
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

    var body: some View {
        ZStack {
            Color.white.ignoresSafeArea()

            VStack(spacing: 0) {
                if showHeader {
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
                }

                ScrollView {
                    VStack(spacing: 24) {
                        Image(systemName: "lightbulb")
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
            onSaveBinding?.wrappedValue = saveRule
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
            ruleType: ruleType,
            isPreset: false
        )
        if autoPinOnCreate {
            ruleRepository.togglePinned(rule)
        }
        if showHeader {
            dismiss()
        }
    }
}

struct CategorySelectorView: View {
    @Environment(\.dismiss) var dismiss
    @Binding var selectedCategory: String
    let categories: [(name: String, icon: String)]

    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {
        ZStack {
            Color.black.opacity(0.3)
                .ignoresSafeArea()
                .onTapGesture {
                    dismiss()
                }

            VStack(spacing: 0) {
                HStack {
                    Spacer()

                    Text(NSLocalizedString("カテゴリーを選択", comment: ""))
                        .font(.system(size: 18, weight: .semibold))
                        .tracking(0.5)

                    Spacer()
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
                    LazyVGrid(columns: columns, spacing: 16) {
                        ForEach(categories, id: \.name) { category in
                            CategoryCard(
                                name: category.name,
                                icon: category.icon,
                                isSelected: selectedCategory == category.name
                            )
                            .onTapGesture {
                                selectedCategory = category.name
                                dismiss()
                            }
                        }
                    }
                    .padding(20)
                }
                .background(Color.white)
            }
            .frame(maxWidth: 600, maxHeight: 700)
            .cornerRadius(20)
            .shadow(color: Color.black.opacity(0.2), radius: 30, x: 0, y: 10)
            .padding(20)
        }
    }
}

struct CategoryCard: View {
    let name: String
    let icon: String
    let isSelected: Bool

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 32, weight: .light))
                .foregroundColor(isSelected ? .blue.opacity(0.8) : .gray.opacity(0.6))

            Text(NSLocalizedString(name, comment: ""))
                .font(.system(size: 13, weight: .medium))
                .tracking(0.3)
                .foregroundColor(isSelected ? .blue.opacity(0.8) : .black)
                .multilineTextAlignment(.center)
                .lineLimit(2)
                .minimumScaleFactor(0.8)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 100)
        .background(isSelected ? Color.blue.opacity(0.08) : Color.white)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(isSelected ? Color.blue.opacity(0.5) : Color.gray.opacity(0.15), lineWidth: isSelected ? 2 : 1.5)
        )
        .cornerRadius(12)
    }
}
