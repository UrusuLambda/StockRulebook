//
//  AddReflectionView.swift
//  StockRulebook
//
//  Created by ThothChildren on 2025/10/25.
//

import SwiftUI

struct AddReflectionView: View {
    @Environment(\.dismiss) var dismiss
    @StateObject private var reflectionRepository = ReflectionRepository()
    @StateObject private var interstitialAd = Interstitial()

    @State private var title = ""
    @State private var content = ""
    @State private var reflectionDate = Date()
    @State private var selectedTags: Set<String> = []
    @State private var showTagInput = false
    @State private var newTag = ""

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

                    Text(NSLocalizedString("日記を記録", comment: ""))
                        .font(.system(size: 18, weight: .semibold))
                        .tracking(0.5)

                    Spacer()

                    Button(action: { saveReflection() }) {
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
                        Image(systemName: "book.pages")
                            .font(.system(size: 56, weight: .thin))
                            .foregroundColor(.purple.opacity(0.3))
                            .padding(.top, 20)

                        VStack(spacing: 20) {
                            StylishDatePicker(selectedDate: $reflectionDate, label: NSLocalizedString("日付", comment: ""))

                            StylishTextField(
                                label: NSLocalizedString("タイトル（任意）", comment: ""),
                                text: $title,
                                placeholder: NSLocalizedString("例: 市場急落", comment: "")
                            )

                            StylishTextEditor(
                                label: NSLocalizedString("内容", comment: ""),
                                text: $content,
                                placeholder: NSLocalizedString("今日の投資について振り返る...", comment: ""),
                                minHeight: 200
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
                                        .foregroundColor(.purple.opacity(0.7))
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 6)
                                        .background(Color.purple.opacity(0.05))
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
        .onAppear {
            // 広告をロード（プレミアムユーザーでない場合のみ）
            if !RevenueCatManager.shared.isPremium {
                interstitialAd.loadInterstitial()
            }
        }
    }

    private var canSave: Bool {
        !content.isEmpty
    }

    private func saveReflection() {
        let reflection = reflectionRepository.createReflection(
            content: content,
            reflectionDate: reflectionDate
        )

        // タイトルを保存
        if !title.isEmpty {
            reflection.title = title
        }

        // タグを保存
        if !selectedTags.isEmpty {
            reflection.tags = Array(selectedTags)
        }

        reflectionRepository.updateReflection(reflection)

        // プレミアムユーザーでない場合、3回に1回広告を表示
        if !RevenueCatManager.shared.isPremium && shouldShowInterstitialAd() {
            if interstitialAd.interstitialAdLoaded {
                interstitialAd.presentInterstitial {
                    dismiss()
                }
            } else {
                dismiss()
            }
        } else {
            dismiss()
        }
    }
}
