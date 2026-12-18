//
//  FloatingTabBar.swift
//  SwarSathi
//
//  Created by Prashant Shah on 08/12/26.
//

import SwiftUI

struct FloatingTabBar: View {
    @Binding var selected: AppTab

    var body: some View {
        HStack(spacing: 4) {
            ForEach(AppTab.allCases) { tab in
                Button {
                    selected = tab
                } label: {
                    VStack(spacing: 2) {
                        Image(systemName: tab.icon)
                        Text(tab.title).font(.caption2)
                    }
                    .foregroundStyle(selected == tab ? Color.white : AppColor.muted)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 8)
                    .background(selected == tab ? AppColor.maroon : Color.clear,
                                in: Capsule())
                }
            }
        }
        .padding(6)
        .background(AppColor.card, in: Capsule())
        .overlay(Capsule().stroke(AppColor.cardStroke, lineWidth: 1))
        .shadow(color: .black.opacity(0.08), radius: 8, y: 4)
        .padding(.horizontal, 24)
    }
}
