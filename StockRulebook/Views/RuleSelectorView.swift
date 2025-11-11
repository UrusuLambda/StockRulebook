//
//  RuleSelectorView.swift
//  StockRulebook
//
//  Created by ThothChildren on 2025/10/25.
//

import SwiftUI

struct RuleSelectorView: View {
    @Environment(\.dismiss) var dismiss
    @StateObject private var ruleRepository = RulePolicyRepository()
    @Binding var selectedRules: Set<RulePolicy>

    @State private var searchText = ""
    @State private var allRules: [RulePolicy] = []
    @State private var filteredRules: [RulePolicy] = []

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Button(action: {
                    dismiss()
                }) {
                    Text(NSLocalizedString("キャンセル", comment: ""))
                        .font(.system(size: 16))
                        .foregroundColor(.blue)
                }

                Spacer()

                Text(NSLocalizedString("ルールを選択", comment: ""))
                    .font(.system(size: 18, weight: .semibold))

                Spacer()

                Button(action: {
                    dismiss()
                }) {
                    Text(NSLocalizedString("完了", comment: ""))
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.blue)
                }
            }
            .padding()
            .background(Color.white)
            .overlay(
                Rectangle()
                    .frame(height: 0.5)
                    .foregroundColor(Color.gray.opacity(0.2)),
                alignment: .bottom
            )

            HStack {
                Image(systemName: "magnifyingglass")
                    .foregroundColor(.gray.opacity(0.5))

                TextField(NSLocalizedString("ルールを検索", comment: ""), text: $searchText)
                    .font(.system(size: 16))
                    .onChange(of: searchText) { newValue in
                        performSearch(query: newValue)
                    }

                if !searchText.isEmpty {
                    Button(action: {
                        searchText = ""
                        filteredRules = allRules
                    }) {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundColor(.gray.opacity(0.5))
                    }
                }
            }
            .padding()
            .background(Color.gray.opacity(0.05))
            .cornerRadius(12)
            .padding(.horizontal, 20)
            .padding(.top, 16)

            ScrollView {
                LazyVStack(spacing: 12) {
                    ForEach(filteredRules, id: \.id) { rule in
                        RuleSelectorCard(
                            rule: rule,
                            isSelected: selectedRules.contains(rule)
                        ) {
                            if selectedRules.contains(rule) {
                                selectedRules.remove(rule)
                            } else {
                                selectedRules.insert(rule)
                            }
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 20)
            }
        }
        .background(Color.white)
        .onAppear {
            allRules = ruleRepository.fetchAllRules()
            filteredRules = allRules
        }
    }

    private func performSearch(query: String) {
        if query.isEmpty {
            filteredRules = allRules
        } else {
            filteredRules = allRules.filter {
                ($0.title?.localizedCaseInsensitiveContains(query) ?? false) ||
                ($0.ruleDescription?.localizedCaseInsensitiveContains(query) ?? false) ||
                ($0.category?.localizedCaseInsensitiveContains(query) ?? false)
            }
        }
    }
}

struct RuleSelectorCard: View {
    let rule: RulePolicy
    let isSelected: Bool
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 12) {
                VStack(alignment: .leading, spacing: 6) {
                    Text(NSLocalizedString(rule.category ?? "その他", comment: ""))
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(.blue)

                    Text(rule.title ?? "")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.black)

                    if let description = rule.ruleDescription, !description.isEmpty {
                        Text(description)
                            .font(.system(size: 13))
                            .foregroundColor(.gray)
                            .lineLimit(1)
                    }
                }

                Spacer()

                Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                    .font(.system(size: 24))
                    .foregroundColor(isSelected ? .blue : .gray.opacity(0.3))
            }
            .padding(16)
            .background(Color.white)
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(isSelected ? Color.blue : Color.gray.opacity(0.15), lineWidth: isSelected ? 2 : 1)
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}
