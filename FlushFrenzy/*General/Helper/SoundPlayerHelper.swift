//
//  SoundPlayerHelper.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/30/25.
//

import Foundation
@preconcurrency import AVFoundation

@MainActor
protocol SoundPlayerDelegate {
    func soundPlayerDidFinishPlaying(player: AVAudioPlayerNode, file: AVAudioFile)
}

extension SoundPlayerDelegate {
    func soundPlayerDidFinishPlaying(player: AVAudioPlayerNode, file: AVAudioFile) { }
}

@Observable
@MainActor
class SoundPlayerHelper: NSObject {
    
    enum State {
        case playing, stopped
    }
    private(set) var state = State.stopped
    var isPlaying: Bool { state == .playing }
    
    var defaults: AppDefaults
    var hapticAudioPlayer: HapticAudioPlayer
    
    var overlaps: Bool { defaults.overlappingSounds }
    
    private(set) var engine: AVAudioEngine
    var playingPlayers: [AVAudioPlayerNode] = []
    
    private var soundPlayingTasks: Set<Task<Void, any Error>> = []
    private var hapticPlayingTasks: Set<Task<Void, any Error>> = []
    
    var delegate: (any SoundPlayerDelegate)?
    
    init(defaults: AppDefaults? = nil, hapticAudioPlayer: HapticAudioPlayer? = nil) {
        self.defaults = defaults ?? AppDefaults()
        self.hapticAudioPlayer = hapticAudioPlayer ?? HapticAudioPlayer()
        self.playingPlayers = []
        self.engine = AVAudioEngine()
    }
    
    func play(_ file: AVAudioFile, hapticSubdirectory: String? = nil) throws {
        // Before playing this sound, stop all other sounds if we should not play them in overlapping time periods
        if !overlaps {
            stopAllSounds()
        }
        
        // Create a player node
        let player = AVAudioPlayerNode()
        
        // Then connect the player node to the engine
        engine.attach(player)
        engine.connect(player, to: engine.mainMixerNode, format: file.processingFormat)
        playingPlayers.append(player)
        
        // Also make sure to play haptics AT THE SAME TIME, IFFFF, the settings say we should
        if defaults.vibrations {
            let url = file.url.deletingPathExtension().lastPathComponent

            hapticPlayingTasks.insert(Task {
                try await hapticAudioPlayer.play(url, subdirectory: hapticSubdirectory)
            })
        }
        
        // Start the engine and play the players, and add a reference to the player in the players array.
        try engine.start()
        
        soundPlayingTasks.insert(
            Task {
                state = .playing
                
                await withCheckedContinuation { continuation in
                    player.scheduleFile(
                        file,
                        at: nil,
                        completionCallbackType: .dataPlayedBack
                    )  { _ in
                    
                    // Once it finished
                    print("[SoundPlayerHelper.play]: Finished playing. Calling audioPlayerFinished")
                    
                    DispatchQueue.main.async {
                        #warning("Called even when stopAllSounds stops all the players.")
                        self.audioPlayerFinished(player, file: file)
                        continuation.resume()
                    }
                }
            }
        })
        
        player.play()
    }
    
    
    func play(category: ToiletSoundCategory) throws {
        let aVAudioFile = try ToiletSoundManager.randomSoundFile(for: category)
        try play(aVAudioFile, hapticSubdirectory: category.rawValue)
    }
    
    func stopAllSounds() {
        // Stop all the playing tasks
        for task in soundPlayingTasks {
            task.cancel()
        }
        soundPlayingTasks.removeAll()
        
        for player in playingPlayers {
            player.stop()
            engine.detach(player)
        }
        playingPlayers.removeAll()
        
        // Make sure to clear all the haptic playing tasks, AND STOP THEM too
        hapticAudioPlayer.stopAll()
        hapticPlayingTasks.removeAll()
        
        state = .stopped
    }
    
    
    private func audioPlayerFinished(_ player: AVAudioPlayerNode, file: AVAudioFile) {
        engine.detach(player)
        // Remove it from the list of currently playing players
        guard let index = playingPlayers.firstIndex(of: player) else {
            print("[SoundPlayerHelper.audioPlayerFinished]: Failed to remove audio player from the list")
            return
        }
        
        playingPlayers.remove(at: index)
        
        print("[SoundPlayerHelper.audioPlayerFinished]: Calling delegate method")
        delegate?.soundPlayerDidFinishPlaying(player: player, file: file)
        
        if playingPlayers.count == 0 {
            state = .stopped
        }
    }
    
}




struct Unique<T>: Identifiable {
    var value: T
    var id = UUID()
}
extension Unique: Codable where T: Codable { }
extension Unique: Hashable where T: Hashable { }
extension Unique: Equatable where T: Equatable { }
extension Unique: Comparable where T: Comparable {
    static func < (lhs: Unique<T>, rhs: Unique<T>) -> Bool {
        lhs.value < rhs.value
    }
}
