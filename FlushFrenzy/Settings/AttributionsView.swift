//
//  AttributionsView.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/30/25.
//

import SwiftUI

struct AttributionsView: View {
    @State private var soundsAttrs: String?
    @State private var errorStr: String?
    
    var body: some View {
        
        // MAIN ATTRIBUTIONS STACK
        VStack(spacing: 30) {
            
            // SOUND ATTRS
            if let soundsAttrs {
                VStack(spacing: 10) {
                    
                    // SOUNDS LABEL
                    Label("Sounds", systemImage: "music.note.list")
                        .labelStyle(FlushFrenzyLabelStyle(level: .heading))
                    
                    Text(soundsAttrs)
                        .foregroundStyle(AppColor.pink.level(500))
                        .font(.smallBody)
                        .multilineTextAlignment(.center)
                }
            } else {
                
                ProgressView("Loading from file...")
                    .onAppear {
                        // Load the attributions file
                        loadAttributions()
                    }
                
            }
        }
    }
    
    private func loadAttributions() {
        guard let attrsURL = Bundle.main.url(forResource: "Attributions", withExtension: "md") else {
            errorStr = "Cannot find Attributions.md file"
            return
        }
        
        do {
            let data = try Data(contentsOf: attrsURL)
            soundsAttrs = String(data: data, encoding: .utf8)
            
            if soundsAttrs == nil {
                errorStr = "Cannot create string from Attributions.md data"
            }
                        
        } catch {
            errorStr = "Cannot read Attributions.md file"
        }
    }
}

#Preview {
    AttributionsView()
}
