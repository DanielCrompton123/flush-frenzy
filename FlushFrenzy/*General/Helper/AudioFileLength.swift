//
//  AudioFileLength.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 8/28/25.
//

import Foundation
import AVFoundation


@MainActor
struct AudioFileLength {
    
    static func find(for url: URL) -> TimeInterval? {
        guard FileManager.default.fileExists(atPath: url.relativePath) else {
            print("[AudioFileLength.fine]: File at \(url.relativePath) does not exist so not building path")
            return nil
        }
        
        let player: AVAudioPlayer
        do {
            player = try AVAudioPlayer(contentsOf: url)
        } catch {
            print("[AudioFileLength.find]: Cannot create audio player for \(url.path())")
            TelemetrySignal.audioFileLengthFind(url: url)
            return nil
        }
        
        return player.duration
    }
    
    
    static func find(forResourceNamed name: String, withExtension ext: String?) -> TimeInterval? {
        guard let url = Bundle.main.url(forResource: name, withExtension: ext) else {
            print("[AudioFileLength.find]: No sound file '\(name).\(String(describing: ext))' found in bundle")
            TelemetrySignal.audioFileLengthFindForResourceNamed(name: name, ext: ext)
            return nil
        }
        
        return find(for: url)
    }
}
