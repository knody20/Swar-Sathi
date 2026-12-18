//
//  InstrumentSheet.swift
//  SwarSathi v2
//
//  Created by Super Charge 2 on 10/12/26.
//

import SwiftUI

enum PracticeInstrument: String, Identifiable {
    case tabla = "Tabla"
    case tanpura = "Tanpura"

    var id: String {
        rawValue
    }
}

struct InstrumentSheet: View {

    let instrument: PracticeInstrument

    @Binding var tempo: Int
    @Binding var taal: String
    @Binding var volume: Double

    @State private var isPlaying = false

    @Environment(\.dismiss) private var dismiss

    var body: some View {

        NavigationStack {

            ScrollView {

                VStack(alignment: .leading, spacing: 30) {

                    // Instrument heading

                    HStack {

                        VStack(alignment: .leading, spacing: 8) {

                            Text(instrument.rawValue)
                                .font(.largeTitle.bold())

                            Text(instrument == .tabla
                                 ? "Practise your Alankars with a steady beat."
                                 : "A steady foundation in Sa.")
                                .font(.subheadline)
                                .foregroundStyle(brown)
                        }

                        Spacer()

                        Image(systemName: instrument == .tabla
                              ? "music.note.list"
                              : "music.note")
                            .font(.system(size: 40))
                            .foregroundStyle(burgundy)
                            .padding()
                            .background(golden)
                            .cornerRadius(16)
                    }

                    // Only show these controls for Tabla

                    if instrument == .tabla {

                        VStack(alignment: .leading, spacing: 20) {

                            Picker("Choose a Taal", selection: $taal) {

                                Text("Teentaal (16)")
                                    .tag("Teentaal")

                                Text("Ektaal (12)")
                                    .tag("Ektaal")

                                Text("Jhaptaal (10)")
                                    .tag("Jhaptaal")

                                Text("Keharwa (8)")
                                    .tag("Keharwa")
                            }
                            .pickerStyle(.menu)

                            Divider()

                            Stepper(
                                "Tempo: \(tempo) BPM",
                                value: $tempo,
                                in: 40...120,
                                step: 5
                            )
                        }
                    }

                    // Demo play and pause button

                    VStack(spacing: 10) {

                        Button {
                            isPlaying.toggle()
                        } label: {

                            Image(systemName: isPlaying
                                  ? "pause.circle.fill"
                                  : "play.circle.fill")
                                .font(.system(size: 85))
                                .foregroundStyle(burgundy)
                        }
                        .buttonStyle(.plain)

                        Text("Audio controls preview only")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: .infinity)

                    // Native volume slider

                    HStack(spacing: 12) {

                        Image(systemName: "speaker.fill")

                        Slider(value: $volume, in: 0...1)

                        Image(systemName: "speaker.wave.3.fill")
                    }
                    .foregroundStyle(brown)
                    .tint(burgundy)
                }
                .padding(24)
            }
            .background(cream.ignoresSafeArea())

            .toolbar {

                ToolbarItem(placement: .confirmationAction) {

                    Button("Done") {
                        dismiss()
                    }
                }
            }
            .navigationBarTitleDisplayMode(.inline)
        }
        .tint(burgundy)
    }
}
