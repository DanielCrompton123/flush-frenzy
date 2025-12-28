//
//  Default sounds.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 8/28/25.
//

import Foundation
internal import UniformTypeIdentifiers

extension ToiletSound {
    
    static func testingDefault(_ num: Int = 0) -> ToiletSound? {
        copyAudioFileIfNeeded(num)
        
        guard let url = Bundle.main.url(forResource: "Sample sound \(num)", withExtension: "m4a") else {
            print("[ToiletSound.testingDefault(\(num))]: No sound file 'Sample sound \(num)' found in bundle")
            return nil
        }
        
        return ToiletSound(
            name: "Sample sound \(num)",
            url: url
        )
    }
    
    fileprivate static func copyAudioFileIfNeeded(_ num: Int) {
        let name = "Sample sound \(num)"
        let dest = URL.temporaryDirectory.appendingPathComponent(name, conformingTo: .m4aAudio)
        
        // Make sure that thge file does not already exist before copying
        if FileManager.default.fileExists(atPath: dest.path(percentEncoded: false)) { return }
        
        guard let source = Bundle.main.url(forResource: name, withExtension: "m4a") else {
            print("[ToiletSound.copyAudioFileIfNeeded]: Cannot find source url for '\(name)'")
            return
        }
        do {
            try FileManager.default.copyItem(at: source, to: dest)
        } catch {
            print("[ToiletSound.copyAudioFileIfNeeded]: Cannot copy sound file from bundle to temp. directory: \(error)")
        }
    }
    
    static var testingDefaults: [ToiletSound] { [testingDefault(0)!, testingDefault(1)!] }
    
}
