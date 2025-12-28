//
//  ClassicView.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/28/25.
//

import SwiftUI
import SwiftData

struct ClassicView: View {
    
    @Environment(\.dismiss) private var dismiss
    @Environment(CustomToiletViewModel.self) private var classicVM
    @Environment(SoundPlayerHelper.self) private var soundPlayerHelper
    @Environment(\.modelContext) var context
    
    @State private var addToiletSoundViewIsPresented = false
    
    var body: some View {
        @Bindable var classicVM = classicVM
        
        ZStack {
            
            ClassicBackground()
            
            // MAIN CONTENT
            VStack(spacing: 40) {
                
                // MARK: Top button row
                HStack {
                    Button("Go home", systemImage: "house.fill") {
                        dismiss()
                    }
                    
                    Spacer()
                    
                    if soundPlayerHelper.isPlaying {
                        Button("Stop all sounds", systemImage: "stop.fill", action: soundPlayerHelper.stopAllSounds)
                    }
                }
                .buttonStyle(SimpleStrokedIconButtonStyle(size: .medium, color: .pink))
                
                // MAIN ROW
                mainRow()
                
                // LOWER ROW
                HStack(spacing: 40) {
                    brushAndPlunger()
                    
                    paperAndBurp()
                }
                .frame(maxWidth: .infinity)
                .padding(.horizontal, 20)
                
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 30)

        }
        .availableToolbarVisibility(.hidden, for: .navigationBar)
        
        // MARK: Customize toilet navigation
        .sheet(item: $classicVM.customizingToilet) { t in
            NavigationStack {
                CustomizeToiletView(toilet: t)
                // Inside nav stack and sheet template
            }
        }
        
        // MARK: Record toilet sound navigation
        .sheet(isPresented: $addToiletSoundViewIsPresented) {
            AddSoundView()
        }
        
        .onAppear(perform: TelemetrySignal.classicViewAppear)
        .onDisappear(perform: TelemetrySignal.classicViewDisappear)
    }
    
    
    @ViewBuilder private func mainRow() -> some View {
        HStack(alignment: .bottom, spacing: 20) {
            // MARK: edit toilet button
            Button(
                "Edit toilet",
                systemImage: "paintbrush.fill",
                action: classicVM.openCustomizeSheet
            )
            
            // MARK: Toilet button
            ToiletButton(toilet: classicVM.selectedToilet)
                .id(String(describing: classicVM.selectedToilet?.cisternFill) + String(describing: classicVM.selectedToilet?.seatFill))
            
            // MARK: Sound button
            Button("Add a toilet sound", systemImage: "speaker.wave.3.fill") {
                addToiletSoundViewIsPresented = true
            }
        }
        .buttonStyle(RoundIconButtonStyle(style: .simplified))
        .padding(.horizontal, 20)

    }
    
    
    @ViewBuilder private func brushAndPlunger() -> some View {
        HStack(spacing: 20) {
            ToiletButton(category: .brush)
                .rotationEffect(.degrees(4))
            
            ToiletButton(category: .plunger)
                .rotationEffect(.degrees(-2))
//                .scaleEffect(1.3)
        }
        .fixedSize(horizontal: true, vertical: false)
    }
    
    
    @ViewBuilder private func paperAndBurp() -> some View {
        VStack(spacing: 20) {
            ToiletButton(category: .paper)
            ToiletButton(category: .burp)
        }
    }
}

#Preview {
    ClassicView()
}
