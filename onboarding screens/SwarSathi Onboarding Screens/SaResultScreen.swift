//
//  SaResultScreen.swift
//  SwarSathi Onboarding Screens
//


import SwiftUI

struct SaResultScreen: View {

    var detectedSa: String
    var onContinue: () -> Void

    var body: some View {

        ZStack {
            AppTheme.background.ignoresSafeArea()

            VStack(alignment: .leading, spacing: 0) {
                Text("Your Sa")
                    .font(.system(size: 34, weight: .bold, design: .serif))
                    .foregroundColor(AppTheme.burgundy)

                Text("Based on the note you sang.")
                    .font(.system(size: 16))
                    .foregroundColor(AppTheme.brown)
                    .padding(.top, 2)

                VStack(spacing: 25) {
                    Text("YOUR COMFORTABLE SA")
                        .font(.system(size: 16, weight: .semibold))
                        .tracking(1.2)
                        .foregroundColor(AppTheme.burgundy)

                    Text(detectedSa.filter { !$0.isNumber })
                        .font(.system(size: 110, weight: .regular))
                        .foregroundColor(.black)
                }
                .frame(maxWidth: .infinity)
                .frame(height: 230)
                .background(AppTheme.lightGold)
                .cornerRadius(25)
                .padding(.top,100)
                Spacer()

                Button(action: {
                    onContinue()
                }) {

                    Text("Let's Begin")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 15)
                        .background(AppTheme.burgundy)
                        .cornerRadius(15)
                }

                Spacer()
                    .frame(height: 10)
            }
            .padding(.top, 20)
            .padding(.horizontal, 25)
        }
    }
}

#Preview {

    SaResultScreen(detectedSa: "A#3") {
        print("Let's Begin tapped")
    }
}
