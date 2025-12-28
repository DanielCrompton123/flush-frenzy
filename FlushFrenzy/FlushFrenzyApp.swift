//
//  FlushFrenzyApp.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/27/25.
//

import SwiftUI
import SwiftData
import AVFoundation
import TelemetryDeck

@main
struct FlushFrenzyApp: App {
    
    @State private var appDefaults = AppDefaults()
    @State private var soundPlayerHelper = SoundPlayerHelper()
    
    @State private var toiletSoundVM = ToiletSoundViewModel()
    @State private var customToiletVM = CustomToiletViewModel()
    
    @State private var audioSessionHelper = AudioSessionHelper()
    
    init() {
        audioSessionHelper.setupForPlayback()
        
        let config = TelemetryDeck.Config(appID: "1C6C693E-79CE-4240-9FA5-678F40FC24E9")
        TelemetryDeck.initialize(config: config)
    }
    
    var body: some Scene {
        WindowGroup {
            HomeView()
                .environment(appDefaults)
                .environment(soundPlayerHelper)
                .environment(customToiletVM)
                .environment(toiletSoundVM)
                .onAppear {
                    soundPlayerHelper.defaults = appDefaults
                    toiletSoundVM.recorder.audioSessionHelper = audioSessionHelper
                }
                .modelContainer(for: [CustomToilet.self, ToiletSound.self])
                .environment(audioSessionHelper)
        }
    }
}
