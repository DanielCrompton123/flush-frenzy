//
//  ToiletSoundListItem.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 8/28/25.
//

import SwiftUI
import LinearShadow

struct ToiletSoundListItem: View {
    
    @Environment(ToiletSoundViewModel.self) private var viewModel
    
    let sound: ToiletSound
    
    @State private var isSelected = false
    @State private var isEditingName = false
    @FocusState private var nameFieldFocused: Bool
        
    var body: some View {
        
        @Bindable var viewModel = viewModel
        
        DisclosureGroup(isExpanded: $isSelected) {
            
            //MARK: - Expanded section
            
            // MARK: Meter
            ToiletSoundListItemMeter(url: sound.url)
            
            // MARK: Bottom buttons
            HStack(spacing: 20) {
                
                ShareLink(
                    item: sound.makeSnapshot(),
                    subject: nil,
                    message: nil,
                    preview: SharePreview(
                        "\(sound.name)",
                        icon: Image(systemName: "music.pages")
                    )
                ) {
                    Label("Share", systemImage: "square.and.arrow.up")
                }
                .buttonStyle(RoundIconButtonStyle(style: .strokeOnly, color: .green))
                
                Button("More", systemImage: "ellipsis") {
                    viewModel.editingToiletSound = sound
                }
                .buttonStyle(RoundIconButtonStyle(style: .strokeOnly, color: .blue))

                Spacer()
                
                lengthText()
            }
            
        } label: {
            // MARK: - Unexpanded section
            
            HStack(spacing: 20) {
                
                // MARK: Play / pause button
                let isPlaying = viewModel.isPlaying(sound)
                
                Button(
                    isPlaying ? "Stop" : "Play",
                    systemImage: isPlaying ? "stop.fill" : "play.fill"
                ) {
                    if isPlaying {
                        viewModel.stopPlayback()
                    } else {
                        viewModel.play(sound: sound)
                    }
                }
                .buttonStyle(RoundIconButtonStyle(style: .shadowStroke))
                .contentTransition(.symbolEffect(.replace))
                
                // MARK: Name and date
                VStack(alignment: .leading, spacing: 10) {
                    soundName()
                    
                    // MARK: Creation date
                    Text(sound.creationDate, format: .dateTime)
                        .font(.smallBody)
                        .foregroundStyle(AppColor.pink.level(300))
                }
            }

        }
        .disclosureGroupStyle(ToiletSoundCardDisclosureGroupStyle())
        
        // MARK: Edit sheet navigation
        .sheet(item: $viewModel.editingToiletSound) { sound in
            EditToiletSoundView(sound: sound)
                .presentationDetents([.medium])
                .presentationBackground(AppColor.pink.level(50))
        }
    }
    
    
    @ViewBuilder private func lengthText() -> some View {
        Text(
            Duration.seconds(sound.length).formatted(
                Duration.TimeFormatStyle(
                    pattern: .minuteSecond
                )
            )
        )
            .font(.smallBody)
            .foregroundStyle(AppColor.pink.level(300))
    }
    
    
    @ViewBuilder private func soundName() -> some View {
        @Bindable var sound = sound
        
        Group {
            if isEditingName {
                TextField("No name", text: $sound.name)
                    .focused($nameFieldFocused)
                    .onSubmit {
                        isEditingName = false
                        sound.name = sound.name.trimmingCharacters(in: .whitespacesAndNewlines)
                    }
                    .textFieldStyle(.plain)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(AppColor.pink.level(50), in: .capsule)
            } else {
                Text(sound.name.isEmpty ? "No name" : sound.name)
            }
        }
        .font(.body)
        .foregroundStyle(AppColor.pink.level(600))
        .frame(maxWidth: .infinity, alignment: .leading)
        .multilineTextAlignment(.leading)
    }
}


//MARK: - Preview

#Preview {
    @Previewable @State var vm = ToiletSoundViewModel()
    
    ZStack {
        AppColor.pink.level(100)
            .ignoresSafeArea()
        
        
        ToiletSoundListItem(sound: ToiletSound.testingDefaults[0])
            .padding(20)
            .frame(height: 300)
    }
    .environment(vm)
}
