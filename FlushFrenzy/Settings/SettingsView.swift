//
//  SettingsView.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/28/25.
//

import SwiftUI

struct SettingsView: View {
    
    @Environment(AppDefaults.self) private var appDefaults
    
    @State private var resetSettingsShows = false
    @State private var attrsShows = false
    
    var body: some View {
        
        @Bindable var appDefaults = appDefaults
            
        VStack(spacing: 30) {
            
            // MARK: Age stepper
            VStack(spacing: 10) {
                Label("Change your age", systemImage: "figure.and.child.holdinghands")
                
                StepperInputField(value: $appDefaults.age, range: 4...99)
                    .frame(maxWidth: 350)
            }
            
            // MARK: Vibrations
            VStack(spacing: 10) {
                Label("Vibrations", systemImage: "iphone.gen3.radiowaves.left.and.right")
                
                Button("Turn vibrations \(appDefaults.vibrations ? "off" : "on")", systemImage: appDefaults.vibrations ? "checkmark.circle.fill" : "xmark.circle.fill") {
                    appDefaults.vibrations.toggle()
                }
                .buttonStyle(HugeIconButtonStyle(color: appDefaults.vibrations ? .green : .red))
            }
            
            
            // MARK: Overlapping sounds
            VStack(spacing: 10) {
                Label("Overlapping sounds", systemImage: "hifispeaker.2.fill")
                
                Button("Turn overlapping sounds \(appDefaults.overlappingSounds ? "off" : "on")", systemImage: appDefaults.overlappingSounds ? "checkmark.circle.fill" : "xmark.circle.fill") {
                    appDefaults.overlappingSounds.toggle()
                }
                .buttonStyle(HugeIconButtonStyle(color: appDefaults.overlappingSounds ? .green : .red))
            }
            
            // MARK: Bottom buttons
            
            Group {
                Button("Read attributions", systemImage: "person.crop.rectangle.stack.fill") {
                    attrsShows = true
                }
                
                Button("Read privacy policy", systemImage: "shield.lefthalf.filled") {
                    
                }
                
                Button("Suggest a feature", systemImage: "lightbulb.max.fill") {
                    
                }
                
                Button("Reset all settings & data", systemImage: "xmark.bin.fill") {
                    resetSettingsShows = true
                }
                .buttonStyle(SimpleStrokedIconButtonStyle(size: .small, textShows: true, color: .red))
            }
            .buttonStyle(SimpleStrokedIconButtonStyle(size: .medium, textShows: true, color: .pink))
            
        }
        .labelStyle(FlushFrenzyLabelStyle())
        
        // MARK: Reset settings sheet
        .sheet(isPresented: $resetSettingsShows) {
            SheetTemplate(title: "Reset settings", closeButtonShows: true, hasBackground: false) {
                ResetAllSettingsView()
            }
            .presentationDetents([.fraction(0.6)])
        }
        
        // MARK: Attributes sheet
        .sheet(isPresented: $attrsShows) {
            SheetTemplate(title: "Attributions", closeButtonShows: true) {
                AttributionsView()
            }
        }
        
        .onAppear(perform: TelemetrySignal.settingsAppear)
        .onDisappear(perform: TelemetrySignal.settingsDisappear)
        
    }
    
}

#Preview {
    @Previewable @State var ad = AppDefaults()
    
    Text("Settings")
        .sheet(isPresented: .constant(true)) {
            SheetTemplate(title: "Settings", closeButtonShows: false) {
                SettingsView()
                    .environment(ad)
                
            }
        }
}
