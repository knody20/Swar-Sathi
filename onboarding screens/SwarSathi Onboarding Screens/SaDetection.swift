//
//  SaDetection.swift
//  SwarSathi Onboarding Screens
//



import SwiftUI

struct SaDetectionScreen: View {

    var onContinue: (String) -> Void
    @State private var selectedStep = 0
    @State private var recordedNotes: [String?] = [nil, nil, nil]
    @StateObject private var detector = PitchDetector()

    let subtitles = [
        "Let’s find your lower vocal limit.",
        "Let’s find your normal vocal limit.",
        "Let’s find your upper vocal limit."
    ]

    let titles = [
        "Sing your lowest ‘Sa’",
        "Sing your normal ‘Sa’",
        "Sing your highest ‘Sa’"
    ]

    let descriptions = [
        "Gently lower your voice to\na note that feels easy to hold",
        "Sing at your most\nnatural and comfortable pitch",
        "Gently raise your voice to\na higher note that feels easy to hold"
    ]

    var body: some View {
        ZStack {
            AppTheme.background.ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 0) {
                Text("Find your Sa")
                    .font(.system(size: 34, weight: .bold, design: .serif))
                    .foregroundColor(AppTheme.burgundy)

                Text(subtitles[selectedStep])
                    .font(.system(size: 16))
                    .foregroundColor(AppTheme.brown)
                    .padding(.top, 2)

                HStack(spacing: 6) {
                    ForEach(0..<3) { index in
                        Capsule()
                        .fill(
                            index == selectedStep ? AppTheme.burgundy : AppTheme.gold
                        )
                        .frame(height: 4)
                    }
                }
                .padding(.top, 45)

                Spacer().frame(height: 70)

                Button(action: {
                    if detector.isListening {
                        detector.stopListening()
                    } else {
                        detector.startListening()
                    }

                }) {
                    HStack {
                        Spacer()
                        ZStack {
                            Circle()
                                .stroke(AppTheme.lightGold, lineWidth: 1)
                                .frame(width: 168, height: 168)

                            Circle()
                                .fill(AppTheme.lightGold)
                                .overlay(
                                    Circle()
                                        .stroke(AppTheme.burgundy, lineWidth: 1.5)
                                )
                                .frame(width: 100, height: 100)

                            Image(systemName: detector.isListening ? "waveform" : "mic")
                                .font(.system(size: 34, weight: .light))
                                .foregroundColor(AppTheme.burgundy)
                        }
                        Spacer()
                    }
                }
                .buttonStyle(.plain)
                .padding(.bottom, 50)

                VStack(spacing: 16) {
                    Text(titles[selectedStep])
                        .font(.system(size: 28, weight: .semibold))
                        .foregroundColor(AppTheme.brown)
                        .multilineTextAlignment(.center)

                    Text(descriptions[selectedStep])
                        .font(.system(size: 16))
                        .foregroundColor(AppTheme.brown)
                        .multilineTextAlignment(.center)
                        .lineSpacing(5)
                    
                    Spacer()
                    
                    if detector.isListening {
                        Text("Listening... sing and hold your note")
                            .font(.system(size: 14))
                            .foregroundColor(AppTheme.burgundy)

                    } else if let note = detector.detectedNote {
                        Text("Detected: \(note)  •  \(Int(detector.frequency)) Hz")
                            .font(.system(size: 14))
                            .foregroundColor(AppTheme.burgundy)

                    } else {
                        Text("Tap the microphone to start")
                            .font(.system(size: 14))
                        .foregroundColor(AppTheme.brown)
                    }
                    
                    if let error = detector.errorMessage {
                        Text(error)
                            .font(.system(size: 12))
                            .foregroundColor(.red)
                            .multilineTextAlignment(.center)
                    }
                }
                .frame(maxWidth: .infinity)
                Spacer()

                HStack(spacing: 30) {

                    Button(action: {
                        detector.stopListening()
                        detector.clearDetection()
                        detector.startListening()
                    }) {
                        Text("Retry")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundColor(AppTheme.burgundy)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 15)
                            .background(AppTheme.lightGold)
                            .overlay(
                                RoundedRectangle(cornerRadius: 15)
                                    .stroke(AppTheme.gold, lineWidth: 1)
                            )
                            .cornerRadius(15)
                    }
                    Button(action: {
                        guard let note = detector.detectedNote else {
                            return
                        }
                        detector.stopListening()
                        recordedNotes[selectedStep] = note
                        if selectedStep < 2 {
                            selectedStep += 1
                            detector.clearDetection()
                        } else {
                            onContinue(recordedNotes[1] ?? note)
                        }

                    }) {
                        Text("Next")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 15)
                            .background(AppTheme.burgundy)
                            .cornerRadius(15)
                    }
                    .disabled(detector.detectedNote == nil || detector.isListening)
                    .opacity(
                        detector.detectedNote == nil || detector.isListening
                        ? 0.5 : 1
                    )
                }
                .padding(.top,10)
                Spacer()
                    .frame(height: 10)
            }
            .padding(.top, 10)
            .padding(.horizontal, 25)
        }
        .onDisappear {
            detector.stopListening()
        }
    }
}

#Preview {
    SaDetectionScreen { note in
        print("Detected Sa: \(note)")
    }
}
