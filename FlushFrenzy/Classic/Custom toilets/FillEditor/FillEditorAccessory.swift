//
//  FillEditorAccessory.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 7/2/25.
//

import SwiftUI
import LinearShadow

struct FillEditorAccessory: View {
    
    @Bindable var fill: Fill
    @Binding var imageConfig: FillImagePickerConfig
    
    var body: some View {
        switch fill.fillType {
        case .color:
            colorPicker()
        case .gradient:
            gradientPreview()
        case .image:
            imageAccessory()
        case .emoji:
            emojiPreview()
        }
    }
    
    
    @ViewBuilder private func colorPicker() -> some View {
        if let b = $fill.fillColor.unwrapWrappedValue() {
            FlushFrenzyColorPicker(selection: b)
                .onChange(of: self.fill.fillColor) { oldValue, newValue in
                    print("[FillEditorAccessory.colorPicker]: fill color changed")
                }
        }
    }
    
    
    @ViewBuilder private func gradientPreview() -> some View {
        Image(.distortedCircle2)
            .resizable()
            .frame(width: 60, height: 60)
            .foregroundStyle(LinearGradient(
                colors: fill.gradientColors?.map(\.swiftUI) ?? [],
                startPoint: .top,
                endPoint: .bottom
            ))
            .effectStroke(AppColor.pink.level(50), width: 2)
    }
    
    
    @ViewBuilder private func imageAccessory() -> some View {
        FillImagePickerAccessory(config: $imageConfig)
    }
    
    
    @ViewBuilder private func emojiPreview() -> some View {
        Image(.distortedCircle3)
            .resizable()
            .frame(width: 60, height: 60)
            .foregroundStyle(AppColor.pink.level(50))
            .linearShadow(finalOffset: 6, color: AppColor.pink.level(400))
            .overlay {
                Text(fill.emoji?.emoji ?? "")
                    .font(.largeTitle)
            }
    }
}
