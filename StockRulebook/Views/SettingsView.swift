//
//  SettingsView.swift
//  StockRulebook
//
//  Created by ThothChildren on 2025/10/25.
//

import SwiftUI

struct SettingsView: View {
    @StateObject private var userSettingsRepository = UserSettingsRepository()
    @State private var investmentStyle: String = ""

    var body: some View {
        ScrollView {
            VStack(spacing: 28) {
                VStack(alignment: .leading, spacing: 16) {
                    Text("投資スタイル")
                        .font(.system(size: 15, weight: .medium))
                        .foregroundColor(.gray.opacity(0.7))

                    Text(investmentStyle.isEmpty ? "未設定" : investmentStyle)
                        .font(.system(size: 17))
                        .foregroundColor(.black)
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color.gray.opacity(0.04))
                        .cornerRadius(10)
                }

                VStack(alignment: .leading, spacing: 16) {
                    Text("アプリ情報")
                        .font(.system(size: 15, weight: .medium))
                        .foregroundColor(.gray.opacity(0.7))

                    VStack(spacing: 0) {
                        SettingRow(title: "バージョン", value: "1.0.0")
                        Divider()
                            .padding(.leading, 16)
                        SettingRow(title: "ビルド", value: "1")
                    }
                    .background(Color.gray.opacity(0.04))
                    .cornerRadius(10)
                }

                VStack(alignment: .leading, spacing: 16) {
                    Text("データ管理")
                        .font(.system(size: 15, weight: .medium))
                        .foregroundColor(.gray.opacity(0.7))

                    Button(action: {
                        // データリセット処理
                    }) {
                        HStack {
                            Text("データをリセット")
                                .font(.system(size: 16))
                                .foregroundColor(.red)

                            Spacer()

                            Image(systemName: "chevron.right")
                                .font(.system(size: 14))
                                .foregroundColor(.gray.opacity(0.3))
                        }
                        .padding()
                        .background(Color.gray.opacity(0.04))
                        .cornerRadius(10)
                    }
                }

                Spacer()
            }
            .padding(.horizontal, 20)
            .padding(.top, 20)
            .padding(.bottom, 100)
        }
        .background(Color.white)
        .onAppear {
            let settings = userSettingsRepository.getOrCreateSettings()
            investmentStyle = settings.investmentStyle ?? "未設定"
        }
    }
}

struct SettingRow: View {
    let title: String
    let value: String

    var body: some View {
        HStack {
            Text(title)
                .font(.system(size: 16))
                .foregroundColor(.black)

            Spacer()

            Text(value)
                .font(.system(size: 16))
                .foregroundColor(.gray.opacity(0.6))
        }
        .padding()
    }
}
