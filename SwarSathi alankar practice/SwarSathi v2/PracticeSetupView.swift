//
//  PracticeSetupView.swift
//  SwarSathi v2
//
//  Created by Super Charge 2 on 09/12/26.
//




import SwiftUI

struct PracticeSetupView: View {

    let alankar: Alankar

    @State private var tempo = 60
    @State private var repetitions = 2

    @State private var taal = "Teentaal"
    @State private var tablaVolume = 0.7
    @State private var tanpuraVolume = 0.5

    @State private var selectedInstrument: PracticeInstrument?

    var body: some View {

        VStack(spacing: 20) {

            ScrollView {

                VStack(alignment: .leading, spacing: 20) {

                    // Heading

                    Text("Practice Setup")
                        .font(.largeTitle.bold())
                        .foregroundStyle(burgundy)

                    // Selected Alankar

                    VStack(alignment: .leading, spacing: 6) {

                        Text(alankar.name)
                            .font(.title2.bold())

                        Text(alankar.swaras.joined(separator: " "))
                            .font(.subheadline)
                            .foregroundStyle(brown)
                    }
                    .frame(
                        maxWidth: .infinity,
                        alignment: .leading
                    )
                    .padding()
                    .background(golden)
                    .cornerRadius(18)

                    // Tempo and repetitions

                    VStack(spacing: 16) {

                        Stepper(
                            "Tempo: \(tempo) BPM",
                            value: $tempo,
                            in: 40...120,
                            step: 5
                        )

                        Stepper(
                            "Repetitions: \(repetitions)",
                            value: $repetitions,
                            in: 1...10
                        )
                    }
                    .padding()
                    .overlay {

                        RoundedRectangle(cornerRadius: 16)
                            .stroke(borderColor)
                    }

                    // Tanpura

                    Button {

                        selectedInstrument = .tanpura

                    } label: {

                        instrumentCard(
                            name: "Tanpura",
                            subtitle: "A steady foundation in Sa",
                            icon: "music.note"
                        )
                    }
                    .buttonStyle(.plain)

                    // Tabla

                    Button {

                        selectedInstrument = .tabla

                    } label: {

                        instrumentCard(
                            name: "Tabla",
                            subtitle: "Rhythm for your riyaaz",
                            icon: "music.note.list"
                        )
                    }
                    .buttonStyle(.plain)
                }
                .padding(24)
            }

            // Start Practice

            Button {

                // Live practice will be implemented later

            } label: {

                Text("Start Practice")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(burgundy)
                    .cornerRadius(14)
            }
            .buttonStyle(.plain)
            .disabled(alankar.swaras.isEmpty)
            .padding(.horizontal, 24)
            .padding(.bottom, 20)
        }
        .background(cream.ignoresSafeArea())
        .navigationBarTitleDisplayMode(.inline)

        // Instrument sheet

        .sheet(item: $selectedInstrument) { instrument in

            InstrumentSheet(
                instrument: instrument,
                tempo: $tempo,
                taal: $taal,
                volume: instrument == .tabla
                    ? $tablaVolume : $tanpuraVolume
            )
            .presentationDetents([.medium, .large])
            .presentationDragIndicator(.visible)
        }
    }

    // Reusable instrument card

    func instrumentCard(
        name: String,
        subtitle: String,
        icon: String
    ) -> some View {

        HStack(spacing: 14) {

            Image(systemName: icon)
                .font(.title2)
                .foregroundStyle(burgundy)
                .frame(width: 52, height: 58)
                .background(golden)
                .cornerRadius(12)

            VStack(alignment: .leading, spacing: 6) {

                Text(name)
                    .font(.headline)
                    .foregroundStyle(.primary)

                Text(subtitle)
                    .font(.caption)
                    .foregroundStyle(brown)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .foregroundStyle(burgundy)
        }
        .padding()
        .background(cream)
        .overlay {

            RoundedRectangle(cornerRadius: 16)
                .stroke(borderColor)
        }
    }
}
#Preview {
    NavigationStack {

        PracticeSetupView(
            alankar: presetAlankars[4]
        )
    }
}
