//
//  PitchDetector.swift
//  SwarSathi Onboarding Screens
//

import SwiftUI
import AVFoundation
import Combine

class PitchDetector: ObservableObject {

    @Published var isListening = false
    @Published var detectedNote: String?
    @Published var frequency: Double = 0
    @Published var errorMessage: String?

    private let audioEngine = AVAudioEngine()//receives and manages incoming audio

    func startListening() {

        guard !isListening else {
            return
        }
        clearDetection()//remove any previous note or detection
        errorMessage = nil
        
        //Apple API for microphone permission
        AVAudioApplication.requestRecordPermission { granted in
            DispatchQueue.main.async{
                if granted {
                    self.startAudioEngine()
                } else {
                    self.errorMessage = "Microphone permission is required."
                }
            }
        }
    }

    private func startAudioEngine() {
        do {
            let session = AVAudioSession.sharedInstance()//session btw app and audio
            
            try session.setCategory(//tell iOS what we want to do
                .record,//record audio
                mode: .measurement,//measurement/analysis
                options: []
            )

            try session.setActive(true)

            let inputNode = audioEngine.inputNode//receive audio through microphone
            let format = inputNode.outputFormat(forBus: 0)

            inputNode.installTap(//allows us to observe and access the audio flowing through a particular audio node in chunks
                onBus: 0,
                bufferSize: 4096,
                format: format
            ) { buffer, time in
                guard let pitch = detectPitch(buffer: buffer) else {
                    return
                }
                let note = convertFrequencyToNote(pitch)
                DispatchQueue.main.async {
                    self.frequency = pitch
                    self.detectedNote = note
                }
            }
            audioEngine.prepare()
            try audioEngine.start()

            isListening = true

        } catch {
            errorMessage = "Could not start microphone: \(error.localizedDescription)"
            stopListening()
        }
    }

    func stopListening() {

        if audioEngine.isRunning {
            audioEngine.stop()
            audioEngine.inputNode.removeTap(onBus: 0)
        }

        isListening = false

        do {
            try AVAudioSession.sharedInstance().setActive(
                false,
                options: .notifyOthersOnDeactivation
            )
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func clearDetection() {

        detectedNote = nil
        frequency = 0
    }
}


private func detectPitch(buffer: AVAudioPCMBuffer) -> Double? {

    guard let samples = buffer.floatChannelData?[0] else {
        return nil
    }

    let sampleRate = buffer.format.sampleRate
    let frameCount = Int(buffer.frameLength)

    guard frameCount > 0 else {
        return nil
    }

    var energy = 0.0
    
    for i in 0..<frameCount {
        energy += Double(samples[i] * samples[i])
    }

    let rms = sqrt(energy / Double(frameCount))

    guard rms > 0.01 else {
        return nil
    }

    let minLag = Int(sampleRate / 1000)
    let maxLag = min(
        Int(sampleRate / 70),
        frameCount / 2
    )

    guard minLag < maxLag else {
        return nil
    }

    var bestLag = 0
    var bestCorrelation = -Double.infinity

    for lag in minLag...maxLag {

        var correlation = 0.0
        var energy1 = 0.0
        var energy2 = 0.0

        for i in 0..<(frameCount - lag) {

            let first = Double(samples[i])
            let second = Double(samples[i + lag])

            correlation += first * second
            energy1 += first * first
            energy2 += second * second
        }

        let denominator = sqrt(energy1 * energy2)

        if denominator > 0 {

            let normalizedCorrelation = correlation / denominator

            if normalizedCorrelation > bestCorrelation {
                bestCorrelation = normalizedCorrelation
                bestLag = lag
            }
        }
    }

    guard bestLag > 0, bestCorrelation > 0.5 else {
        return nil
    }

    let frequency = sampleRate / Double(bestLag)

    guard frequency >= 70 && frequency <= 1000 else {
        return nil
    }

    return frequency
}


private func convertFrequencyToNote(_ frequency: Double) -> String {

    let noteNames = [
        "C", "C#", "D", "D#", "E", "F", "F#", "G", "G#", "A", "A#", "B"
    ]

    let midiNumber = Int(
        round(69 + 12 * log2(frequency / 440))
    )

    let noteIndex = (midiNumber % 12 + 12) % 12
    let octave = midiNumber / 12 - 1

    return "\(noteNames[noteIndex])\(octave)"
}
