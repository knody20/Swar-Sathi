//
//  SwarSathiApp.swift
//  SwarSathi
//
//  Created by Prashant Shah on 08/12/26.
//

import SwiftUI

@main
struct SwarSathiApp: App {
    var body: some Scene {
        WindowGroup {
            MainTabView()
                .preferredColorScheme(.light)   // dark mode isn't designed yet
        }
    }
}
