//
//  ContentView.swift
//  Audio recorder
//
//  Created by Daniel Crompton on 8/15/25.
//

import SwiftUI
import AVFoundation


// define a protocol for the delegate
// Any classes that want to be delegates for audio recorder  must handle cases when the recording finishes
@MainActor
protocol AudioRecorderDelegate {
    func audioRecorderDidFinishRecording(recorder: AudioRecorder, successfully flag: Bool)
}


@Observable
@MainActor
class AudioRecorder: NSObject {
    
    var audioSessionHelper: AudioSessionHelper?
    
    
    //MARK: - Permission
    private(set) var permissionState = AVAudioApplication.shared.recordPermission
    
    func requestPermission() {
        // The app's Info.plist must contain an NSMicrophoneUsageDescription key with a string value explaining to the user how the app uses this data.

        AVAudioApplication.requestRecordPermission() { [unowned self] allowed in
            DispatchQueue.main.async {
                self.permissionState = AVAudioApplication.shared.recordPermission
            }
        }
    }
    
    //MARK: - State and recording
    
    enum State: Equatable {
        case notRecording, recording, paused, recorded(URL)
    }
    
    private(set) var state = State.notRecording
    
    private var recorder: AVAudioRecorder?
    
    var delegate: (any AudioRecorderDelegate)?
    
            
    var recordingDuration: TimeInterval {
        return recorder?.currentTime ?? 0
    }
    
    func record(to url: URL, isMeteringEnabled: Bool) throws {
        // If permision has not been asked for, ask for it
        if permissionState == .undetermined { requestPermission() }
                
        if recorder == nil {
            
            // Store recording settings
            let settings = [
                AVFormatIDKey: Int(kAudioFormatMPEG4AAC),
                AVSampleRateKey: 12000,
                AVNumberOfChannelsKey: 1,
                AVEncoderAudioQualityKey: AVAudioQuality.high.rawValue
            ]
            
            recorder = try AVAudioRecorder(url: url, settings: settings)
            recorder?.delegate = self
            recorder?.isMeteringEnabled = isMeteringEnabled
        }
        
        record()
    }
    
    
    func record() {
        guard let recorder else {
            print("[AudioRecorder.record]: Do not call this method when no recorder has been set and it's still nil.")
            return
        }
        
        if let audioSessionHelper {
            audioSessionHelper.setupForRecording()
        } else {
            print("[AudioRecorder.record]: Cannot set the audio session category for recording, as the helper was nil.")
        }
        
        recorder.record()
        if recorder.isMeteringEnabled {
            startMetering()
        }
        state = .recording
        
        print("[AudioRecorder.record]: Recording audio to \(recorder.url)")
        
    }
    
    
    func pause() {
        guard state == .recording else { return }
        
        state = .paused
        recorder?.pause()
        stopMetering(resets: false)
    }
    
    
    func stop() {
        guard state == .recording || state == .paused else { return }
        
        recorder?.stop()
        // (Don't stop metering here, that will be done in the delegate method
    }
    
    
    func cancel() {
        stop()
        recorder?.deleteRecording()
        state = .notRecording
    }
    
    
    func reset() {
        state = .notRecording
    }
    
    
    //MARK: - Metering
    
    private(set) var meter: Float = 0
    var meterNormalized: Float { normalized(meterReading: meter) }
    
    private(set) var cumulativeMeter: [Float] = []
    var cumulativeNormalizedMeter: [Float] {
        cumulativeMeter.map { pow(10, $0 / 20) }
    }
    private var meterTimer: Timer?
    
    private func startMetering(frequency: Double = 20) {
        // Metering is done by repeatedly loading from the audio recorder.
        
        meterTimer = Timer.scheduledTimer(
            withTimeInterval: 1/frequency,
            repeats: true
        ) { [weak self] timer in
            guard let self else { return }
            
            Task { @MainActor in
                self.recorder?.updateMeters()
                let m = self.recorder?.averagePower(forChannel: 0) ?? 0.0
                self.meter = m
                self.cumulativeMeter.append(m)               
            }
        }
    }
    
    private func stopMetering(resets: Bool = true) {
        meterTimer?.invalidate()
        meterTimer = nil
        meter = resets ? 0 : meter
        cumulativeMeter = resets ? [] : cumulativeMeter
    }
    
    
    private func normalized(meterReading: Float) -> Float {
        min(max(pow(10, meterReading / 20), 0), 1)
    }
    
}

nonisolated extension AudioRecorder: AVAudioRecorderDelegate {
    func audioRecorderDidFinishRecording(_ recorder: AVAudioRecorder, successfully flag: Bool) {
        Task { @MainActor in
            if !flag {
                print("[AudioRecorder]: Unsuccessfully finished recording")
            }
            
            self.state = .recorded(recorder.url)
            if recorder.isMeteringEnabled == true {
                self.stopMetering()
                self.cumulativeMeter.removeAll()
            }
            self.recorder = nil
            
            do {
                let bytes = try Data(contentsOf: recorder.url).count
                print("[AudioRecorder]: Finished audio recording to \(recorder.url.relativePath): \(bytes)B")
            } catch {
                print("[AudioRecorder]: Finished audio recording to \(recorder.url.relativePath) but could not create Data to access file size.")
            }
            
            self.delegate?
                .audioRecorderDidFinishRecording(
                    recorder: self,
                    successfully: flag
                )
            
            if let audioSessionHelper = self.audioSessionHelper {
                audioSessionHelper.setupForPlayback()
            } else {
                print("[AudioRecorder.audioRecorderDidFinishRecording]: Cannot set the audio session category for playback, as the helper was nil.")
            }
        }
    }
}
