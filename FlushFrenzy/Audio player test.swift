
//  Audio player.swift
//  iOS App
//
//  Created by Daniel Crompton on 9/17/25.
//

import SwiftUI
@preconcurrency import AVFoundation

struct Audio_player: View {
    let engine = AVAudioEngine()
    @State var playerNode: AVAudioPlayerNode?
    
    var body: some View {
        Button("Play") {
            let audioFile = try! AVAudioFile(
                forReading: Bundle.main.url(forResource: "48430__angel_perez_grandi__toilet-santander", withExtension: "wav", subdirectory: "Toilet")!
            )
            let audioEngine = AVAudioEngine()
            playerNode = AVAudioPlayerNode()
            let playerNode = playerNode!
            

            // Attach the player node to the audio engine.
            audioEngine.attach(playerNode)


            // Connect the player node to the output node.
            audioEngine.connect(playerNode,
                                to: audioEngine.outputNode,
                                format: audioFile.processingFormat)
            
            
            try! audioEngine.start()
            playerNode.play()
            
            
            playerNode.scheduleFile(audioFile,
                                    at: nil,
                                    completionCallbackType: .dataPlayedBack) { _ in
                playerNode.stop()
                audioEngine.stop()
            }
        }
    }
}

#Preview {
    Audio_player()
}
