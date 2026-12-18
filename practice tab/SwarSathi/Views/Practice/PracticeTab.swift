//
//  PracticeTab.swift
//  SwarSathi
//
//  Created by Prashant Shah on 08/12/26.
//

import SwiftUI

struct PracticeTab: View {
    @Binding var path: NavigationPath

    var body: some View {
        NavigationStack(path: $path) {
            PracticeHomeView()
                .navigationDestination(for: PracticeRoute.self) { route in
                    PlaceholderScreen(title: route.title)
                }
        }
    }
}
