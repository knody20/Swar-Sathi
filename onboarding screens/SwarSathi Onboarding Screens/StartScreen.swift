//
//  StartScreen.swift
//  SwarSathi Onboarding Screens
//

import SwiftUI

struct StartScreen: View {
    var onGetStarted: () -> Void
    var body: some View {

        ZStack(alignment: .topLeading){
            AppTheme.background.ignoresSafeArea()
            
            Image("StartPic").resizable().opacity(0.55)
            VStack{
                Spacer()
                    .frame(height: 35)
                VStack(alignment:.leading,spacing: 10) {
                    Text("SwarSathi")
                        .font(.system(size: 38, weight: .bold, design: .serif))
                        .foregroundColor(AppTheme.burgundy)
                    
                    Text("Practice Indian Classical music\nat your own pace.")
                    .font(.system(size: 18))
                    .foregroundColor(AppTheme.brown)
                    
                    Spacer()
                }
                .padding(.trailing, 95)
                
                Button(action: {
                    onGetStarted()
                }){
                    Text("Get Started")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(AppTheme.burgundy)
                        .cornerRadius(15)
                }
                .padding(.horizontal, 30)
                
                Spacer()
                    .frame(height: 10)
            }
        }
    }
}

#Preview {
    StartScreen {
        print("Get Started tapped")
    }
}
