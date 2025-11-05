//
//  AppReviewPrompt.swift
//  StockRulebook
//
//  Created by ThothChildren on 2025/10/27.
//

import SwiftUI
import StoreKit

struct AppReviewPromptView: View {
    @Binding var isPresented: Bool
    @State private var showThankYou = false

    var body: some View {
        ZStack {
            Color.black.opacity(0.4)
                .ignoresSafeArea()
                .onTapGesture {
                    // タップしても閉じないようにする
                }

            VStack(spacing: 24) {
                if showThankYou {
                    // フィードバックありがとうメッセージ
                    VStack(spacing: 20) {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.system(size: 60))
                            .foregroundColor(.green)

                        Text(NSLocalizedString("フィードバックありがとう", comment: ""))
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(.black)
                            .multilineTextAlignment(.center)

                        Text(NSLocalizedString("今後もより良いアプリを目指します", comment: ""))
                            .font(.system(size: 15))
                            .foregroundColor(.gray.opacity(0.8))
                            .multilineTextAlignment(.center)

                        Button(action: {
                            isPresented = false
                        }) {
                            Text(NSLocalizedString("閉じる", comment: ""))
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 14)
                                .background(Color.blue)
                                .cornerRadius(10)
                        }
                    }
                    .padding(32)
                    .background(Color.white)
                    .cornerRadius(20)
                    .shadow(color: Color.black.opacity(0.2), radius: 20, x: 0, y: 10)
                    .padding(.horizontal, 40)
                } else {
                    // 満足度確認
                    VStack(spacing: 20) {
                        Image(systemName: "heart.circle.fill")
                            .font(.system(size: 60))
                            .foregroundColor(.pink)

                        Text(NSLocalizedString("アプリを楽しんでいますか？", comment: ""))
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(.black)
                            .multilineTextAlignment(.center)

                        Text(NSLocalizedString("あなたの意見が私たちの励みになります", comment: ""))
                            .font(.system(size: 15))
                            .foregroundColor(.gray.opacity(0.8))
                            .multilineTextAlignment(.center)

                        VStack(spacing: 12) {
                            Button(action: {
                                requestReview()
                            }) {
                                HStack {
                                    Image(systemName: "star.fill")
                                        .foregroundColor(.yellow)
                                    Text(NSLocalizedString("はい、楽しんでいます！", comment: ""))
                                        .font(.system(size: 16, weight: .semibold))
                                }
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 14)
                                .background(
                                    LinearGradient(
                                        colors: [Color.blue, Color.blue.opacity(0.8)],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                                .cornerRadius(10)
                            }

                            Button(action: {
                                withAnimation {
                                    showThankYou = true
                                }
                            }) {
                                Text(NSLocalizedString("まだまだです", comment: ""))
                                    .font(.system(size: 15))
                                    .foregroundColor(.gray.opacity(0.7))
                            }
                        }
                    }
                    .padding(32)
                    .background(Color.white)
                    .cornerRadius(20)
                    .shadow(color: Color.black.opacity(0.2), radius: 20, x: 0, y: 10)
                    .padding(.horizontal, 40)
                }
            }
        }
    }

    private func requestReview() {
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
            SKStoreReviewController.requestReview(in: windowScene)
        }
        isPresented = false
    }
}
