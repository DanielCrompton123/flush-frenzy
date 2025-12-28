//
//  AudioSessionHelper.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 9/27/25.
//

import Foundation
import AVFoundation


@Observable
@MainActor
class AudioSessionHelper {
    
    private let session = AVAudioSession.sharedInstance()
    
    
    func setupForPlayback() {
        do {
            try session.setCategory(.playback,
                                    mode: .default,
                                    options: [])
        } catch {
            TelemetrySignal.audioSessionHelper("setupForPlayback")
            print("[AudioSessionHelper.setupForPlayback]: Cannot set audio session to playback: \(error)")
        }
        
        do {
            try session.setActive(true)
        } catch {
            TelemetrySignal.audioSessionHelper("setupForPlayback")
            print("[AudioSessionHelper.setupForPlayback]: Cannot set active to true: \(error)")
        }
    }
    
    
    func setupForRecording() {
        do {
            try session.setCategory(.record,
                                    mode: .default,
                                    options: [.allowBluetoothHFP])
        } catch {
            TelemetrySignal.audioSessionHelper("setupForRecording")
            print("[AudioSessionHelper.setupForRecording]: Cannot set audio session to playback: \(error)")
        }
        
        do {
            try session.setActive(true)
        } catch {
            TelemetrySignal.audioSessionHelper("setupForRecording")
            print("[AudioSessionHelper.setupForRecording]: Cannot set active to true: \(error)")
        }
    }
}

