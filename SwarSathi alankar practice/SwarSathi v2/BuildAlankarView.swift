//
//  BuildAlankarView.swift
//  SwarSathi v2
//
//  Created by Super Charge 2 on 06/12/26.
//



import SwiftUI

struct BuildAlankarView: View {

    @Binding var customizedAlankars: [Alankar]

    @State private var selectedSwaras: [String] = []

    @Environment(\.dismiss) private var dismiss

    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {

        VStack(spacing: 20) {

            ScrollView {

                VStack(alignment: .leading, spacing: 16) {
                    // Heading
                    VStack(alignment: .leading, spacing: 4) {

                        Text("Build Your Alankar")
                            .font(.largeTitle.bold())
                            .foregroundStyle(burgundy)

                        Text("Tap the swaras to create your sequence.")
                            .font(.subheadline)
                            .foregroundStyle(brown)
                    }
                    // Sequence heading
                    HStack {

                        Text("Your Sequence")
                            .font(.title3.bold())

                        Spacer()

                        Text("\(selectedSwaras.count) notes")
                            .font(.subheadline)
                            .foregroundStyle(brown)
                    }
                    .padding(.top, 24)

                    // Selected sequence

                    if selectedSwaras.isEmpty {

                        Text("Your sequence will appear here")
                            .font(.subheadline)
                            .foregroundStyle(brown)
                            .frame(maxWidth: .infinity)
                            .frame(height: 100)
                            .overlay {
                                RoundedRectangle(cornerRadius: 16)
                                    .stroke(borderColor)
                            }

                    } else {

                        LazyVGrid(columns: columns, spacing: 12) {

                            ForEach(selectedSwaras.indices,
                                    id: \.self) { index in

                                HStack(spacing: 5) {

                                    Text(selectedSwaras[index])
                                        .font(.headline)
                                        .frame(maxWidth: .infinity)
                                        .frame(height: 44)
                                        .background(golden)
                                        .cornerRadius(12)

                                    if index < selectedSwaras.count - 1 {

                                        Image(systemName: "arrow.right")
                                            .font(.caption.bold())
                                            .foregroundStyle(brown)
                                    }
                                }
                            }
                        }
                        .padding()
                        .overlay {
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(borderColor)
                        }
                    }

                    // Undo and Clear All

                    HStack(spacing: 12) {

                        Button {
                            if !selectedSwaras.isEmpty {
                                selectedSwaras.removeLast()
                            }
                        } label: {
                            Label("Undo",
                                  systemImage: "arrow.uturn.backward")
                                .padding(12)
                                .overlay {
                                    RoundedRectangle(cornerRadius: 10)
                                        .stroke(borderColor)
                                }
                        }

                        Button {
                            selectedSwaras.removeAll()
                        } label: {
                            Label("Clear All", systemImage: "trash")
                                .padding(12)
                                .overlay {
                                    RoundedRectangle(cornerRadius: 10)
                                        .stroke(borderColor)
                                }
                        }
                    }
                    .font(.subheadline)
                    .foregroundStyle(burgundy)
                    .buttonStyle(.plain)
                    .disabled(selectedSwaras.isEmpty)

                    // Swara buttons

                    LazyVGrid(columns: columns, spacing: 10) {

                        ForEach(availableSwaras) { swara in

                            Button {

                                selectedSwaras.append(swara.symbol)

                            } label: {

                                VStack(spacing: 5) {

                                    Text(swara.name)
                                        .font(.title3)
                                        .fontWeight(.medium)
                                        .foregroundStyle(burgundy)

                                    Text(swara.type)
                                        .font(.caption2)
                                        .foregroundStyle(brown)
                                }
                                .frame(maxWidth: .infinity)
                                .frame(height: 64)
                                .background(cream)
                                .overlay {
                                    RoundedRectangle(cornerRadius: 15)
                                        .stroke(borderColor)
                                }
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.top, 40)
                }
                .padding(24)
            }
            .scrollIndicators(.hidden)

            // Save Alankar
            Button {
                saveAlankar()
            } label: {

                Text("Save Alankar")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 18)
                    .background(
                        selectedSwaras.isEmpty
                        ? burgundy.opacity(0.4)
                        : burgundy
                    )
                    .cornerRadius(14)
            }
            .buttonStyle(.plain)
            .disabled(selectedSwaras.isEmpty)
            .padding(.horizontal, 24)
            .padding(.bottom, 20)
        }
        .background(cream.ignoresSafeArea())
    }

    // Save to Customized Alankars

    func saveAlankar() {
            let nextNumber = customizedAlankars.count + 1
            let newAlankar = Alankar(
                number: nextNumber,
                name: "My Alankar \(nextNumber)",
                swaras: selectedSwaras
            )
            customizedAlankars.append(newAlankar)
            dismiss()
        }
}


