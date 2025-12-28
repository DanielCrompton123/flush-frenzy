//
//  FillEditorBody.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 7/2/25.
//

import SwiftUI
import MCEmojiPicker
import LinearShadow

struct FillEditorBody: View {
    
    let fill: Fill
    @Binding var imageConfig: FillImagePickerConfig
    
    @State private var emojiPickerShows = false
    
    var body: some View {
        @Bindable var fill = fill
        
        switch fill.fillType {
        case .color:
            EmptyView()
            
        case .gradient:
            //MARK: - Gradient editor
            if let b = $fill.gradientColors.unwrapWrappedValue() {
                FillGradientEditor(colors: b)
            }
            
        case .image:
            
            //MARK: - Image body
            FillImagePickerBody(config: $imageConfig)
            
        case .emoji:
            
            //MARK: - Emoji & color pickers
            HStack {
                // BACKGROUND COLOR PICKER
                backgroundColorPicker()
                
                Spacer()
                
                // EMOJI PICKER
                emojiPicker()
            }
            .labelStyle(FlushFrenzyLabelStyle())
        }

    }
    
    
    @ViewBuilder private func emojiPicker() -> some View {
        @Bindable var fill = fill
        
        if let b = $fill.emoji.unwrapWrappedValue() {
            VStack(spacing: 10) {
                Label("Emoji", systemImage: "toilet.circle.fill")
                Button(fill.emoji?.emoji ?? "") {
                    emojiPickerShows = true
                }
                .buttonStyle(RoundIconButtonStyle(style: .simplified))
                .emojiPicker(
                    isPresented: $emojiPickerShows,
                    selectedEmoji: b.emoji,
                    arrowDirection: .down,
                    customHeight: 400
                )
            }
        }
    }
    
    
    @ViewBuilder private func backgroundColorPicker() -> some View {
        @Bindable var fill = fill
        
        if let b = $fill.emoji.unwrapWrappedValue() {
            VStack(spacing: 10) {
                Label("Background", systemImage: "eyedropper.halffull")
                FlushFrenzyColorPicker(selection: b.background)
            }
        }
    }
    
    
    @ViewBuilder private func image(_ uiImage: UIImage) -> some View {
        
    }
}
