//
//  MainTabView.swift
//  SwarSathi
//
//  Created by Prashant Shah on 08/12/26.
//

import SwiftUI

struct MainTabView: View {
    @State private var selected: AppTab = .practice
    @State private var practicePath = NavigationPath()

    // Show the bar everywhere except on pushed Practice screens.
    private var showBar: Bool {
        selected != .practice || practicePath.isEmpty
    }

    var body: some View {
        TabView(selection: $selected) {
            PlaceholderScreen(title: "Insights")
                .tag(AppTab.insights)
                .toolbar(.hidden, for: .tabBar)

            PracticeTab(path: $practicePath)
                .tag(AppTab.practice)
                .toolbar(.hidden, for: .tabBar)

            PlaceholderScreen(title: "Sangeet Guru")
                .tag(AppTab.guru)
                .toolbar(.hidden, for: .tabBar)
        }
        // Our own bar sits above the content and pushes it up automatically.
        .safeAreaInset(edge: .bottom) {
            if showBar {
                FloatingTabBar(selected: $selected)
            }
        }
    }
}

#Preview { MainTabView() }
