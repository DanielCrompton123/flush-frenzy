//
//  HapticHelperView.swift
//  Haptics test
//
//  Created by Daniel Crompton on 8/14/25.
//

import SwiftUI
import CoreHaptics
import AVFAudio


@Observable
@MainActor
class HapticAudioPlayer {
    private var engine: CHHapticEngine?
    var overlaps = true
    
    init() {
        do {
            try setupEngine()
        } catch {
            #if !DEBUG
            TelemetrySignal.hapticAudioPlayerInitError(error: error)
            print("[HapticAudioPlayer]: Error initializing: \(error)")
            #endif
        }
    }
    
    private func setupEngine() throws {
        // Create and configure a haptic engine.
        // Associate the haptic engine with the default audio session
        // to ensure the correct behavior when playing audio-based haptics.
        let audioSession = AVAudioSession.sharedInstance()
        engine = try CHHapticEngine(audioSession: audioSession)
        
        guard let engine = engine else {
            print("[HapticAudioPlayer]: Failed to create engine!")
            return
        }
        
        // The stopped handler alerts you of engine stoppage due to external causes.
        engine.stoppedHandler = { reason in
            print("[HapticAudioPlayer]: The engine stopped for reason: \(reason.rawValue)")
            switch reason {
            case .audioSessionInterrupt:
                print("[HapticAudioPlayer]: Audio session interrupt")
            case .applicationSuspended:
                print("[HapticAudioPlayer]: Application suspended")
            case .idleTimeout:
                print("[HapticAudioPlayer]: Idle timeout")
            case .systemError:
                print("[HapticAudioPlayer]: System error")
            case .notifyWhenFinished:
                print("[HapticAudioPlayer]: Playback finished")
            case .gameControllerDisconnect:
                print("[HapticAudioPlayer]: Controller disconnected.")
            case .engineDestroyed:
                print("[HapticAudioPlayer]: Engine destroyed.")
            @unknown default:
                print("[HapticAudioPlayer]: Unknown error")
            }
        }
 
        // The reset handler provides an opportunity for your app to restart the engine in case of failure.
        engine.resetHandler = {
            // Try restarting the engine.
            print("[HapticAudioPlayer]: The engine reset --> Restarting now!")
            do {
                try self.engine?.start()
            } catch {
                print("[HapticAudioPlayer]: Failed to restart the engine: \(error)")
            }
        }

    }
    
    
    func play(_ filename: String, subdirectory: String? = nil) async throws {
        guard let engine else { return }
        
        // Stop the currently playing haptics if we need to, otherwise play it too
        
        if overlaps {
            try _play(filename, subdirectory: subdirectory)
        } else {
            try await engine.stop()
            try _play(filename, subdirectory: subdirectory)
        }

    }
    
    
    private func _play(_ filename: String, subdirectory: String? = nil) throws {
        guard let engine else { return }
        
        if let url = Bundle.main.url(forResource: filename + "_combined", withExtension: "ahap", subdirectory: subdirectory) {
            
            // Start the engine in case it's idle.
            try engine.start()
            
            // Tell the engine to play a pattern.
            try engine.playPattern(from: url)
            
        } else {
            print("[HapticAudioPlayer]: Audio file '\(filename).ahap' not found in bundle.")
            // Will happen for custom sounds (ToiletSound instances) who have not been converted to AHAPs.
        }
    }
    
    
    func stopAll() {
        engine?.stop()
    }
}




struct TestView: View {
    @State private var player = HapticAudioPlayer()
    
    var body: some View {
        List {
            Button("Play sample") {
                Task {
                    do {
                        try await player.play("sound")
                    } catch {
                        print("Error playing sample: \(error)")
                    }
                }
            }
            
            Button("Play drums") {
                Task {
                    do {
                        try await player.play("Drums")
                    } catch {
                        print("Error playing drums: \(error)")
                    }
                }
            }
            
            Toggle("At the same time?", isOn: $player.overlaps)
            
            Button("Stop all", action: player.stopAll)
        }
    }
}
