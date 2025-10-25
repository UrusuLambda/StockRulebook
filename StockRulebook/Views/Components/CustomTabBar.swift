//
//  CustomTabBar.swift
//  StockRulebook
//
//  Created by ThothChildren on 2025/10/25.
//

import SwiftUI

enum Tab: String, CaseIterable {
    case rules = "ルール"
    case records = "記録"
    case settings = "設定"

    var icon: String {
        switch self {
        case .rules:
            return "chart.line.uptrend.xyaxis"
        case .records:
            return "square.and.pencil"
        case .settings:
            return "gearshape"
        }
    }
}

struct CustomTabBar: View {
    @Binding var selectedTab: Tab

    var body: some View {
        HStack(spacing: 40) {
            ForEach(Tab.allCases, id: \.self) { tab in
                Button(action: {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                        selectedTab = tab
                    }
                }) {
                    Image(systemName: tab.icon)
                        .font(.system(size: selectedTab == tab ? 26 : 24))
                        .foregroundColor(selectedTab == tab ? .blue : Color.gray.opacity(0.4))
                        .scaleEffect(selectedTab == tab ? 1.1 : 1.0)
                }
                .buttonStyle(PlainButtonStyle())
            }
        }
        .padding(.vertical, 16)
        .padding(.horizontal, 24)
        .background(
            Capsule()
                .fill(Color.white)
                .shadow(color: Color.black.opacity(0.08), radius: 20, x: 0, y: 10)
        )
        .padding(.horizontal, 40)
        .padding(.bottom, 20)
    }
}
