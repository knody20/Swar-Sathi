//
//  PracticeHomeView.swift
//  SwarSathi
//
//  Created by Prashant Shah on 08/12/26.
//

import SwiftUI

struct PracticeHomeView: View {
    @State private var showProfile = false
    let userName = "Anchal"          // placeholder for now

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                header

                VStack(spacing: 12) {
                    NavigationLink(value: PracticeRoute.warmups) {
                        ActionRow(icon: "flame.fill",
                                  title: "Warmup Exercises",
                                  subtitle: "Prepare your voice")
                    }
                    NavigationLink(value: PracticeRoute.focusedAlankar) {
                        ActionRow(icon: "target",
                                  title: "Focused Alankar Session",
                                  subtitle: "Work on your weak notes")
                    }
                }
                .buttonStyle(.plain)

                HStack(spacing: 12) {
                    NavigationLink(value: PracticeRoute.alankarList) {
                        BigTile(icon: "music.note.list",
                                title: "Alankar Practice",
                                subtitle: "Sing set patterns")
                    }
                    NavigationLink(value: PracticeRoute.openRiyaz) {
                        BigTile(icon: "waveform",
                                title: "Open Riyaz",
                                subtitle: "Sing freely",
                                isPrimary: false)
                    }
                }
                .buttonStyle(.plain)
            }
            .padding(.horizontal, 20)
            .padding(.top, 8)
        }
        .background(AppColor.background.ignoresSafeArea())
        .toolbar(.hidden, for: .navigationBar)
        .sheet(isPresented: $showProfile) {
            PlaceholderScreen(title: "Profile")
        }
    }

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("Hi, \(userName)")
                    .font(.system(size: 28, weight: .bold))
                    .foregroundStyle(AppColor.ink)
                Text("What would you like to practise today?")
                    .font(.subheadline)
                    .foregroundStyle(AppColor.muted)
            }
            Spacer()
            Button {
                showProfile = true
            } label: {
                Image(systemName: "person.fill")
                    .foregroundStyle(AppColor.maroon)
                    .frame(width: 44, height: 44)
                    .background(AppColor.sand, in: Circle())
            }
        }
    }
}
