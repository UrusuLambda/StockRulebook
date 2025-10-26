//
//  DiaryView.swift
//  StockRulebook
//
//  Created by ThothChildren on 2025/10/25.
//

import SwiftUI

struct DiaryView: View {
    @StateObject private var reflectionRepository = ReflectionRepository()
    @State private var reflections: [Reflection] = []
    @State private var showAddReflection = false
    @State private var selectedReflection: Reflection?

    var body: some View {
        ZStack {
            if reflections.isEmpty {
                VStack(spacing: 20) {
                    Spacer()

                    Image(systemName: "book")
                        .font(.system(size: 56))
                        .foregroundColor(.gray.opacity(0.25))

                    Text(NSLocalizedString("日記がありません", comment: ""))
                        .font(.system(size: 17, weight: .medium))
                        .foregroundColor(.gray.opacity(0.6))

                    Spacer()
                }
            } else {
                ScrollView {
                    LazyVStack(spacing: 14) {
                        ForEach(reflections, id: \.id) { reflection in
                            StylishReflectionCard(reflection: reflection)
                                .onTapGesture {
                                    selectedReflection = reflection
                                }
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 60)
                    .padding(.bottom, 100)
                }
            }

            VStack {
                Spacer()
                HStack {
                    Spacer()
                    Button(action: {
                        showAddReflection = true
                    }) {
                        Image(systemName: "plus")
                            .font(.system(size: 24, weight: .medium))
                            .foregroundColor(.white)
                            .frame(width: 60, height: 60)
                            .background(
                                Circle()
                                    .fill(Color.blue)
                                    .shadow(color: Color.blue.opacity(0.3), radius: 12, x: 0, y: 6)
                            )
                    }
                    .padding(.trailing, 24)
                    .padding(.bottom, 100)
                }
            }
        }
        .background(Color.white)
        .onAppear {
            refreshReflections()
        }
        .fullScreenCover(isPresented: $showAddReflection) {
            AddReflectionView()
                .onDisappear {
                    refreshReflections()
                }
        }
        .fullScreenCover(item: $selectedReflection) { reflection in
            ReflectionDetailView(reflection: reflection)
                .onDisappear {
                    refreshReflections()
                }
        }
    }

    private func refreshReflections() {
        reflections = reflectionRepository.fetchAllReflections()
    }
}

struct StylishReflectionCard: View {
    let reflection: Reflection

    var body: some View {
        HStack(spacing: 0) {
            Rectangle()
                .fill(Color.blue.opacity(0.7))
                .frame(width: 4)

            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    if let date = reflection.reflectionDate {
                        HStack(spacing: 4) {
                            Image(systemName: "calendar")
                                .font(.system(size: 11))
                                .foregroundColor(.gray.opacity(0.5))
                            Text(date.formatted(date: .abbreviated, time: .omitted))
                                .font(.system(size: 13))
                                .foregroundColor(.gray.opacity(0.6))
                        }
                    }

                    Spacer()

                    if reflection.relatedRule != nil {
                        Image(systemName: "link.circle.fill")
                            .foregroundColor(.blue.opacity(0.5))
                            .font(.system(size: 13))
                    }

                    if reflection.relatedTrade != nil {
                        Image(systemName: "yensign.circle.fill")
                            .foregroundColor(.green.opacity(0.5))
                            .font(.system(size: 13))
                    }
                }

                Text(reflection.content ?? "")
                    .font(.system(size: 15))
                    .foregroundColor(.black)
                    .lineLimit(3)
                    .lineSpacing(3)

                if let rule = reflection.relatedRule {
                    HStack(spacing: 6) {
                        Image(systemName: "tag.fill")
                            .font(.system(size: 10))
                            .foregroundColor(.blue.opacity(0.6))
                        Text(rule.title ?? "")
                            .font(.system(size: 12))
                            .foregroundColor(.blue.opacity(0.8))
                    }
                }
            }
            .padding(16)
        }
        .background(Color.white)
        .cornerRadius(10)
        .shadow(color: Color.black.opacity(0.04), radius: 8, x: 0, y: 2)
    }
}
