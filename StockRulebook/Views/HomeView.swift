//
//  HomeView.swift
//  StockRulebook
//
//  Created by ThothChildren on 2025/10/25.
//

import SwiftUI

struct HomeView: View {
    @StateObject private var repository = RulePolicyRepository()
    @State private var searchText = ""
    @State private var searchResults: [RulePolicy] = []
    @State private var selectedRule: RulePolicy?

    var body: some View {
        VStack(spacing: 0) {
            VStack(spacing: 16) {
                Text("ルール検索")
                    .font(.system(size: 28, weight: .bold))
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.top, 20)

                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray.opacity(0.5))

                    TextField("ルール・ポリシーを検索", text: $searchText)
                        .font(.system(size: 16))
                        .onChange(of: searchText) { newValue in
                            performSearch(query: newValue)
                        }

                    if !searchText.isEmpty {
                        Button(action: {
                            searchText = ""
                            searchResults = []
                        }) {
                            Image(systemName: "xmark.circle.fill")
                                .foregroundColor(.gray.opacity(0.5))
                        }
                    }
                }
                .padding()
                .background(Color.gray.opacity(0.05))
                .cornerRadius(12)
            }
            .padding(.horizontal, 20)

            if searchResults.isEmpty && !searchText.isEmpty {
                VStack(spacing: 12) {
                    Image(systemName: "magnifyingglass")
                        .font(.system(size: 48))
                        .foregroundColor(.gray.opacity(0.3))
                        .padding(.top, 80)

                    Text("検索結果なし")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(.gray.opacity(0.6))

                    Text("別のキーワードで検索してください")
                        .font(.system(size: 14))
                        .foregroundColor(.gray.opacity(0.4))
                }
                .frame(maxHeight: .infinity)
            } else if searchResults.isEmpty {
                VStack(spacing: 12) {
                    Image(systemName: "text.magnifyingglass")
                        .font(.system(size: 48))
                        .foregroundColor(.gray.opacity(0.3))
                        .padding(.top, 80)

                    Text("ルール・ポリシーを検索")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(.gray.opacity(0.6))

                    Text("キーワード、カテゴリーで検索できます")
                        .font(.system(size: 14))
                        .foregroundColor(.gray.opacity(0.4))
                }
                .frame(maxHeight: .infinity)
            } else {
                ScrollView {
                    LazyVStack(spacing: 12) {
                        ForEach(searchResults, id: \.id) { rule in
                            RulePolicyCard(rule: rule)
                                .onTapGesture {
                                    selectedRule = rule
                                }
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                }
            }
        }
        .background(Color.white)
        .fullScreenCover(item: $selectedRule) { rule in
            RuleDetailView(rule: rule)
        }
    }

    private func performSearch(query: String) {
        if query.isEmpty {
            searchResults = []
        } else {
            searchResults = repository.searchRules(query: query)
        }
    }
}

struct RulePolicyCard: View {
    let rule: RulePolicy

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(rule.category ?? "その他")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.blue)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.blue.opacity(0.1))
                    .cornerRadius(6)

                Spacer()

                if rule.isActive {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.green)
                        .font(.system(size: 16))
                }
            }

            Text(rule.title ?? "")
                .font(.system(size: 18, weight: .semibold))
                .foregroundColor(.black)

            if let description = rule.ruleDescription, !description.isEmpty {
                Text(description)
                    .font(.system(size: 14))
                    .foregroundColor(.gray)
                    .lineLimit(2)
            }
        }
        .padding(16)
        .background(Color.white)
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.gray.opacity(0.15), lineWidth: 1)
        )
    }
}
