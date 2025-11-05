//
//  ReflectionDetailView.swift
//  StockRulebook
//
//  Created by ThothChildren on 2025/10/25.
//

import SwiftUI

struct ReflectionDetailView: View {
    @Environment(\.dismiss) var dismiss
    @StateObject private var reflectionRepository = ReflectionRepository()

    let reflection: Reflection

    @State private var isEditing = false
    @State private var title = ""
    @State private var content = ""
    @State private var reflectionDate = Date()
    @State private var selectedTags: Set<String> = []
    @State private var showTagInput = false
    @State private var newTag = ""
    @State private var showDeleteConfirmation = false

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Button(action: { dismiss() }) {
                    Image(systemName: "xmark")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(.gray.opacity(0.6))
                }

                Spacer()

                if isEditing {
                    Button(action: { saveReflection() }) {
                        Text(NSLocalizedString("保存", comment: ""))
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.blue)
                    }
                } else {
                    HStack(spacing: 16) {
                        Button(action: { showDeleteConfirmation = true }) {
                            Image(systemName: "trash")
                                .font(.system(size: 16, weight: .medium))
                                .foregroundColor(.red.opacity(0.8))
                        }

                        Button(action: { startEditing() }) {
                            Text(NSLocalizedString("編集", comment: ""))
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(.blue)
                        }
                    }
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

            ScrollView {
                VStack(spacing: 24) {
                    Image(systemName: "book.pages")
                        .font(.system(size: 56, weight: .thin))
                        .foregroundColor(.purple.opacity(0.3))
                        .padding(.top, 8)

                    if isEditing {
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
                                placeholder: NSLocalizedString("日記の内容を入力...", comment: ""),
                                minHeight: 300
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
                    } else {
                        VStack(alignment: .leading, spacing: 20) {
                            HStack {
                                Image(systemName: "calendar")
                                    .font(.system(size: 16))
                                    .foregroundColor(.purple.opacity(0.7))

                                Text(reflection.reflectionDate?.formatted(date: .long, time: .omitted) ?? "")
                                    .font(.system(size: 16, weight: .medium))
                                    .tracking(0.3)
                                    .foregroundColor(.purple.opacity(0.8))
                            }

                            Rectangle()
                                .fill(Color.gray.opacity(0.1))
                                .frame(height: 1)

                            if let reflectionTitle = reflection.title, !reflectionTitle.isEmpty {
                                Text(reflectionTitle)
                                    .font(.system(size: 24, weight: .bold))
                                    .tracking(0.5)
                                    .foregroundColor(.black.opacity(0.9))
                            }

                            Text(reflection.content ?? "")
                                .font(.system(size: 16, weight: .regular))
                                .tracking(0.3)
                                .foregroundColor(.black.opacity(0.9))
                                .lineSpacing(8)

                            // タグ表示
                            if !reflection.tags.isEmpty {
                                VStack(alignment: .leading, spacing: 8) {
                                    Text(NSLocalizedString("タグ", comment: ""))
                                        .font(.system(size: 13, weight: .medium))
                                        .foregroundColor(.gray.opacity(0.7))
                                        .tracking(0.5)

                                    FlowLayout(spacing: 8) {
                                        ForEach(reflection.tags, id: \.self) { tag in
                                            Text(tag)
                                                .font(.system(size: 13, weight: .medium))
                                                .foregroundColor(.purple.opacity(0.8))
                                                .tracking(0.2)
                                                .padding(.horizontal, 12)
                                                .padding(.vertical, 6)
                                                .background(Color.purple.opacity(0.1))
                                                .cornerRadius(16)
                                        }
                                    }
                                }
                            }
                        }
                        .padding(.horizontal, 20)
                    }
                }
                .padding(.bottom, 40)
            }
        }
        .background(Color.white)
        .onAppear {
            loadReflectionData()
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
        .alert(NSLocalizedString("日記を削除", comment: ""), isPresented: $showDeleteConfirmation) {
            Button(NSLocalizedString("キャンセル", comment: ""), role: .cancel) {}
            Button(NSLocalizedString("削除", comment: ""), role: .destructive) {
                deleteReflection()
            }
        } message: {
            Text(NSLocalizedString("この日記を削除してもよろしいですか？", comment: ""))
        }
    }

    private func loadReflectionData() {
        title = reflection.title ?? ""
        content = reflection.content ?? ""
        reflectionDate = reflection.reflectionDate ?? Date()
        selectedTags = Set(reflection.tags)
    }

    private func startEditing() {
        loadReflectionData()
        isEditing = true
    }

    private func saveReflection() {
        reflection.title = title.isEmpty ? nil : title
        reflection.content = content
        reflection.reflectionDate = reflectionDate
        reflection.tags = Array(selectedTags)
        reflectionRepository.updateReflection(reflection)
        isEditing = false
    }

    private func deleteReflection() {
        reflectionRepository.deleteReflection(reflection)
        dismiss()
    }
}
