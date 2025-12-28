//
//  ToiletSoundManager.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/30/25.
//

import SwiftUI
import AVFoundation
import SwiftData

@MainActor
struct ToiletSoundManager {
    
    static func randomSoundFile(for category: ToiletSoundCategory) throws -> AVAudioFile {
        // Find a random sound file URL for the category given
        // - Get main folder URL for resources

        // - Get all URLs inside
        let allURLs = Bundle.main.urls(
            forResourcesWithExtension: nil,
            subdirectory: category.rawValue
        ) ?? []
        
        // - Make sure to filter out the AHAP files
        var urls = allURLs.filter { (url: URL) in
            url.pathExtension == "wav"
        }
        
        urls.append(contentsOf: toiletSoundURLs(for: category) ?? [])
        
        // - Pick a random one
        guard let randomURL = urls.randomElement() else {
            print("[ToiletSoundManager]: \(category.rawValue) folder is empty, no toilet sound URL")
            TelemetrySignal.toiletSoundManagerNoSoundsForCategory(category)
            throw NSError(domain: "ToiletSoundManager", code: 1)
        }
        
        // Create audio player and return
        return try TelemetrySignal.toiletSoundManagerCannotCreateFile(url: randomURL) {
            try AVAudioFile(forReading: randomURL)
        }
    }
    
    
    static private func toiletSoundURLs(for category: ToiletSoundCategory) -> [URL]? {
        
        let desc = FetchDescriptor<ToiletSound>()
        
        do {
            let sounds = try ModelContainerState.shared.context.fetch(desc)
            return sounds.filter { $0.category == category }.map(\.url)
            
        } catch {
            print("[ToiletSoundManager.toiletSoundURLs]: Cannot fetch toilet sounds from ModelContainerState's context with category \(category): \(error)")
            TelemetrySignal.cannotFindUserAddedSounds(category)
            return nil
        }
    }
}
