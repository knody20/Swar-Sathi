//
//  ContentView.swift
//  SwarSathi Onboarding Screens
//

import SwiftUI

struct ContentView: View {
    
    @State private var currentScreen = "start"
    @State private var detectedSa = "—"

    var body: some View {

        if currentScreen == "start" {
            StartScreen{
                currentScreen = "welcome"
            }
        } else if currentScreen == "welcome" {
            WelcomeScreen {
                currentScreen = "saDetection"
            }
        } else if currentScreen == "saDetection" {
            SaDetectionScreen { note in
                detectedSa = note
                currentScreen = "saResult"
            }

        } else if currentScreen == "saResult" {
            SaResultScreen(detectedSa: detectedSa){
                currentScreen = "home"
            }
        } else {
            //HomeScreen()
        }
    }
}

#Preview {
    ContentView()
}
