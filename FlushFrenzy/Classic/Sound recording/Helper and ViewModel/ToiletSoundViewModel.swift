//
//  ToiletSoundViewModel.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 8/28/25.
//

import SwiftUI
internal import UniformTypeIdentifiers
import SwiftData
import AVFoundation
import AudioWaveform


// Conform to audio recorder delegate, meaning we have to implement (add the functionality for) all functions and declare any variables (none in this case) defined by the protocol
@Observable
@MainActor
class ToiletSoundViewModel: AudioRecorderDelegate, SoundPlayerDelegate {
    
    // Initializer to set the delegate for recorder
    init() {
        // recorder.delegate is any type that conforms to the AudioRecorderDelegate protocol
        // self (instance of ToiletSoundViewModel) does (checkmakrk)
        // So we can set self to the delegate property of the audio recorder
        recorder.delegate = self
        playbackPlayer.delegate = self
    }
    
    //MARK: - Recording and stopping
    
    var context: ModelContext?
    private(set) var recorder = AudioRecorder()
    var recordingToiletSound: ToiletSound?
    
    func record() {
        // when not recording, start recording
        // when paused, resume recording
        // when stopped, disable the button
        // when recording, stop
        
        switch recorder.state {
        case .notRecording:
            let url: URL
            do {
                url = try FileManager.default.url(for: .documentDirectory, in: .userDomainMask, appropriateFor: nil, create: false)
            } catch {
                url = .temporaryDirectory
                print("[ToiletSoundViewModel.record]: Cannot create URL for documents directory to record sound to. \(error). Used temporary directory instead: \(url)")
            }
            
            recordingToiletSound = ToiletSound(subdirectory: url)
            // [AudioFileLength.find]: Cannot create audio player for /Users/daniel/Library/Developer/CoreSimulator/Devices/27A2052F-8752-428C-BED1-D7313C338271/data/Containers/Data/Application/4988DCF4-B520-431F-933D-8055F7D84046/tmp/8EDE56D2-A5C6-4D6A-956E-EE5571627A17.m4a
            // Only happens when creating for the first time, and no file has been recorded yet.
            
            do {
                try recorder.record(to: recordingToiletSound!.url, isMeteringEnabled: true)
            } catch {
                TelemetrySignal.cannotRecord(error, url)
                print("[ToiletSoundViewModel.record]: Cannot record audio: \(error)")
            }
            
        case .paused:
            recorder.record()
            
        case .recorded:
            print("[ToiletSoundViewModel.record]: Cannot record 2 sounds at the moment")
            
        case .recording:
            stop()
        }

    }
    
    func stop() {
        recorder.stop()
        
        if let context, let recordingToiletSound {
            context.insert(recordingToiletSound)
        } else {
            print("[ToiletSoundViewModel stop()]: Cannot insert toilet sound to context. Make sure context or recordingToiletSound property is not nil")
        }
    }
    
    
    // Implement the method required by the protocol.
    // Called when the audio recorder finishes recording -- we can prove implementation and do anything
    // In this case we reset the state
    func audioRecorderDidFinishRecording(recorder: AudioRecorder, successfully flag: Bool) {
        recorder.reset()
    }
    
    
    //MARK: - Selection and Playback
    
    var editingToiletSound: ToiletSound?
    
    
    func delete() {
        guard let editingToiletSound else {
            print("[ToiletSoundViewModel.delete]: Cannot delete toilet sound -- not editing any")
            return
        }
        
        guard let context else {
            print("[ToiletSoundViewModel.delete]: context is nil so cannot remove sound \(editingToiletSound.name) from SwiftData")
            return
        }
        
        context.delete(editingToiletSound)
       
        // Now remove the audio file from documents
        do {
            try FileManager.default.removeItem(at: editingToiletSound.url)
        } catch {
            TelemetrySignal.cannotDeleteAudioFile(error, editingToiletSound.url)
            print("[ToiletSoundViewModel.delete]: Cannot delete the \(editingToiletSound.name) audio file: \(error)")
        }
        
        // Now hide the edit sheet
        self.editingToiletSound = nil
    }

    var playbackPlayer = SoundPlayerHelper(defaults: AppDefaults(age: 1, overlappingSounds: false, vibrations: false))
    
    private var playbackStartDate: Date?
    private var currentPlaybackFullDuration: TimeInterval?
    var playingBackSound: ToiletSound?
    
    var playbackProgress: CGFloat {
        guard let playbackStartDate, let currentPlaybackFullDuration else { return 1 }
        let timePlayed = playbackStartDate.distance(to: Date())
        
        return timePlayed / currentPlaybackFullDuration
    }
        
    func play(sound: ToiletSound) {
        // get the audio file from the model
        guard let avFile = sound.audioFile else {
            print("[ToiletSoundViewModel.play]: Cannot get sound's audio file to playback.")
            return
        }
        
        // Play the player
        do {
            try playbackPlayer.play(avFile)
            playbackStartDate = Date()
            currentPlaybackFullDuration = Double(avFile.length) / avFile.processingFormat.sampleRate
            
            playingBackSound = sound
        } catch {
            TelemetrySignal.cannotPlayPlayer(error, avFile.url)
            print("[ToiletSoundViewModel.playSound]: Cannot play audio player from URL \(sound.url.path()): \(error)")
        }
        
    }
    
    func stopPlayback() {
        playbackPlayer.stopAllSounds()
    }
    
    
    func soundPlayerDidFinishPlaying(player: AVAudioPlayerNode, file: AVAudioFile) {
        playbackStartDate = nil
        currentPlaybackFullDuration = nil
        playingBackSound = nil
    }
    
    
    func isPlaying(_ sound: ToiletSound) -> Bool {
        playbackPlayer.isPlaying && playingBackSound == sound
    }
}
