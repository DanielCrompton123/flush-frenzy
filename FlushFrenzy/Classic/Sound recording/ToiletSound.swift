//
//  ToiletSound.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 8/28/25.
//

import SwiftUI
import AVFoundation
import SwiftData


@Model
class ToiletSound: Identifiable {
    @Attribute(.unique) private(set) var id: UUID
    var name: String
    var url: URL
    var category: ToiletSoundCategory
    private(set) var creationDate: Date
    
    init(name: String = "",
         category: ToiletSoundCategory = .toilet,
         url: URL) {
        
        self.id = UUID()
        self.name = name
        self.url = url
        self.category = category
        self.creationDate = Date()
    }
    
    init(name: String = "",
         category: ToiletSoundCategory = .toilet,
         subdirectory: URL) {
        
        let id = UUID()
        self.id = id
        self.name = name
        let u = subdirectory.appendingPathComponent(id.uuidString, conformingTo: .m4aAudio)
        self.url = u
        self.category = category
        self.creationDate = Date()
    }
    
    @MainActor var audioFile: AVAudioFile? {
        get {
            do {
                return try AVAudioFile(forReading: url)
            } catch {
                TelemetrySignal.toiletSoundAudioFileError(error)
                print("[ToiletSound.audioFile]: Error getting audio file: \(error)")
                return nil
            }
        }
    }
    
    @MainActor var length: TimeInterval {
        get {
            guard let f = audioFile else {
                print("[ToiletSounds.length]: audioPlayer was nil so cannot retrieve.")
                return 0.0
            }
            return Double(f.length) / f.processingFormat.sampleRate
        }
    }
    
    var categoryRaw: String { category.rawValue }
}
