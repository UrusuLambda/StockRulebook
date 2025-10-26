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
    @State private var content = ""
    @State private var reflectionDate = Date()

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
                    Button(action: { startEditing() }) {
                        Text(NSLocalizedString("編集", comment: ""))
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.blue)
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

                            StylishTextEditor(
                                label: NSLocalizedString("内容", comment: ""),
                                text: $content,
                                placeholder: NSLocalizedString("日記の内容を入力...", comment: ""),
                                minHeight: 300
                            )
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

                            Text(reflection.content ?? "")
                                .font(.system(size: 16, weight: .regular))
                                .tracking(0.3)
                                .foregroundColor(.black.opacity(0.9))
                                .lineSpacing(8)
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
    }

    private func loadReflectionData() {
        content = reflection.content ?? ""
        reflectionDate = reflection.reflectionDate ?? Date()
    }

    private func startEditing() {
        loadReflectionData()
        isEditing = true
    }

    private func saveReflection() {
        reflection.content = content
        reflection.reflectionDate = reflectionDate
        reflectionRepository.updateReflection(reflection)
        isEditing = false
    }
}
