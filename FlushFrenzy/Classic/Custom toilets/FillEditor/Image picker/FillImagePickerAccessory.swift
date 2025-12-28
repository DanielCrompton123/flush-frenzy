//
//  FillImagePicker.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 8/3/25.
//

import SwiftUI
import LinearShadow

struct FillImagePickerAccessory: View {
    @Binding var config: FillImagePickerConfig
    
    var body: some View {
        Button(
            config.loadState == .notStarted ? "Choose" : "Change",
            systemImage: "photo.artframe"
        ) {
            config.photosPickerShows = true
        }
        .buttonStyle(PlainFilledButtonStyle(size: .small))
    }
}
