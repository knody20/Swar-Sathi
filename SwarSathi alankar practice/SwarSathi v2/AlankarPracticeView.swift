//
//  AlankarPracticeView.swift
//  SwarSathi v2
//
//  Created by Super Charge 2 on 08/12/26.
//

import SwiftUI

struct AlankarPracticeView: View {

    @State private var selectedTab = "Presets"
    @State private var searchText = ""
    @State private var customizedAlankars = sampleCustomAlankars

    let tabs = ["Presets", "Customized"]

    var currentAlankars: [Alankar] {
        if selectedTab == "Presets" {
            return presetAlankars
        } else {
            return customizedAlankars
        }
    }

    var filteredAlankars: [Alankar] {

        if searchText.isEmpty {
            return currentAlankars
        }

        return currentAlankars.filter { alankar in

            alankar.name.lowercased()
                .contains(searchText.lowercased())

            ||

            alankar.swaras.joined(separator: " ")
                .lowercased()
                .contains(searchText.lowercased())
        }
    }

    var body: some View {

        NavigationStack {

            VStack(alignment: .leading, spacing: 24) {

                Text("Alankar Practice")
                    .font(.largeTitle.bold())
                    .foregroundStyle(burgundy)


                HStack(spacing: 0) {

                    ForEach(tabs, id: \.self) { tab in

                        Button {

                            selectedTab = tab
                            searchText = ""

                        } label: {

                            Text(tab)
                                .font(.subheadline)
                                .foregroundStyle(.black)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 12)
                                .background(
                                    selectedTab == tab
                                    ? golden : Color.clear
                                )
                                .clipShape(Capsule())
                        }
                        .buttonStyle(.plain)
                    }
                }
                .background(golden.opacity(0.2))
                .clipShape(Capsule())

                HStack {
                    Image(systemName: "magnifyingglass")

                    TextField("Search", text: $searchText)
                }
                .foregroundStyle(burgundy)
                .padding(12)
                .background(golden.opacity(0.45))
                .clipShape(Capsule())


                ScrollView {

                    LazyVStack(spacing: 10) {

                        ForEach(filteredAlankars) { alankar in

                            NavigationLink {

                                PracticeSetupView(
                                    alankar: alankar
                                )

                            } label: {

                                HStack(spacing: 14) {

                                    Text("\(alankar.number)")
                                        .font(.title2.bold())
                                        .foregroundStyle(burgundy)
                                        .frame(width: 44, height: 44)
                                        .background(golden)
                                        .cornerRadius(12)

                                    VStack(
                                        alignment: .leading,
                                        spacing: 6
                                    ) {

                                        Text(alankar.name)
                                            .font(.headline)
                                            .foregroundStyle(.primary)

                                        Text(
                                            alankar.swaras.joined(
                                                separator: " "
                                            )
                                        )
                                        .font(.subheadline)
                                        .foregroundStyle(brown)
                                    }

                                    Spacer()

                                    Image(systemName: "chevron.right")
                                        .foregroundStyle(burgundy)
                                        .fontWeight(.semibold)
                                }
                                .padding()
                                .background(cream)
                                .cornerRadius(18)
                                .shadow(
                                    color: .black.opacity(0.06),
                                    radius: 3,
                                    x: 0,
                                    y: 2
                                )
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.bottom, 8)
                }
                

                // Create New Alankar

                if selectedTab == "Customized" {

                    NavigationLink {

                        BuildAlankarView(
                            customizedAlankars: $customizedAlankars
                        )

                    } label: {

                        Text("Create New Alankar")
                            .font(.headline)
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 18)
                            .background(burgundy)
                            .cornerRadius(14)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(24)
            .background(cream.ignoresSafeArea())
            .onAppear {
                searchText = ""
            }
        }
        .tint(burgundy)
    }
}

#Preview {
    AlankarPracticeView()
}

