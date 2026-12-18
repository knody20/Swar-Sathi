//
//  WelcomeScreen.swift
//  SwarSathi Onboarding Screens
//


import SwiftUI

struct WelcomeScreen: View {
    var onContinue: () -> Void
    
    var body: some View {
        ZStack {
            AppTheme.background.ignoresSafeArea()
            Image("WelcomePic").resizable()
            
            VStack(spacing: 16) {
                Spacer().frame(height: 200)

                Text("Welcome")
                    .font(.system(size: 34, weight: .bold,design: .serif))
                    .foregroundColor(AppTheme.burgundy)

                Text("Your journey into Indian classical music begins here.")
                    .font(.system(size: 16))
                    .foregroundColor(AppTheme.brown)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 30)

                Spacer()
                
                Button(action: {
                    onContinue()
                }) {
                    HStack {
                        Image(systemName: "apple.logo").font(.system(size: 20))
                        Text("Continue with Apple")
                    }
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(.black)
                    .cornerRadius(14)
                }

                Button(action: {
                    onContinue()
                }) {
                    HStack(spacing: 5){
                        Image("GoogleLogo").resizable().frame(width: 20, height: 20)
                        Text("Continue with Google")
                    }
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(AppTheme.burgundy)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(.orange.opacity(0.25))
                    .cornerRadius(14)
                }
                VStack(spacing: 8){
                    Text("By continuing, you agree to the")
                        .font(.system(size: 14))
                        .foregroundColor(AppTheme.brown)
                        .padding(.horizontal, 20)
                    Text(" Terms and Privacy Policy.")
                        .font(.system(size: 14))
                        .foregroundColor(AppTheme.burgundy)
                        .underline()
                        .padding(.horizontal, 20)
                }
                Spacer()
                    .frame(height: 10)
            }
            .padding(.horizontal, 30)
        }
    }
}

#Preview {
    WelcomeScreen {
        print("Continue tapped")
    }
}
