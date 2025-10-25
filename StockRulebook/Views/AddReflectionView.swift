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

                    Text("日記を記録")
                        .font(.system(size: 18, weight: .semibold))
                        .tracking(0.5)

                    Spacer()

                    Button(action: { saveReflection() }) {
                        Text("保存")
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
                            StylishDatePicker(selectedDate: $reflectionDate, label: "日付")

                            StylishTextEditor(
                                label: "内容",
                                text: $content,
                                placeholder: "今日の投資について振り返る...",
                                minHeight: 200
                            )

                            VStack(alignment: .leading, spacing: 10) {
                                Text("タグ（任意）")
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
                                            Text("タグを追加")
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
        .alert("タグを追加", isPresented: $showTagInput) {
            TextField("タグ名", text: $newTag)
            Button("キャンセル", role: .cancel) {}
            Button("追加") {
                if !newTag.isEmpty {
                    selectedTags.insert(newTag)
                    newTag = ""
                }
            }
        }
    }

    private var canSave: Bool {
        !content.isEmpty
    }

    private func saveReflection() {
        _ = reflectionRepository.createReflection(
            content: content,
            reflectionDate: reflectionDate
        )
        dismiss()
    }
}
