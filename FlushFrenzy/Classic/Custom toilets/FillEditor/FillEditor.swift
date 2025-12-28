//
//  FillEditor.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 7/1/25.
//

import SwiftUI
import PhotosUI
import LinearShadow


struct FillEditor: View {
    let fill: Fill
    
    @State private var imageConfig = FillImagePickerConfig()
    
    var body: some View {
        
        VStack(spacing: 10) {
            
            HStack {
                // MARK: Type picker
                FillTypePicker(fill: fill)
                    .minimumScaleFactor(0.4)
                    .lineLimit(1)

                Spacer()
                
                // MARK: TRAILING ACCESSORY (preview / color picker / image pick button)
                FillEditorAccessory(fill: fill, imageConfig: $imageConfig)
            }
            
            
            // MARK: FILL TYPE-RELATED EDITOR
            FillEditorBody(fill: fill, imageConfig: $imageConfig)
                .allowsHitTesting(fill.fillType != .image)
            // MYSTERIOUS ERROR related to the IMAGE BODY where without this, for portrait images displayed, the fill type picker & accessory buttons presses aren't registered.
            // View size is correct - checked.
        }
        
        .onAppear {
            if let d = fill.imageData {
                imageConfig.imageData = d
                imageConfig.loadState = .loaded(d)
            }
        }
        
        // MARK: On change for image config
        .onChange(of: imageConfig.imageData) { oldValue, newValue in
            guard let newValue else { return }
            fill.imageData = newValue
            fill.updateValues()
        }
    }
    
    private func defaultImage() -> Data {
        guard let uiImage = UIImage(named: "Default toilet background") else {
            assertionFailure("Default toilet background asset not found")
            TelemetrySignal.fillEditorNoDefaultImage()
            return Data()
        }
        // Try PNG representation first
        if let pngData = uiImage.pngData() {
            return pngData
        }
        // Fallback to JPEG if PNG fails
        if let jpegData = uiImage.jpegData(compressionQuality: 1.0) {
            return jpegData
        }
        assertionFailure("Could not convert image to data")
        TelemetrySignal.fillEditorErrorConvertingToData()
        return Data()
    }
}

#Preview {
    @Previewable @State var fill = Fill(color: CodableColor(from: .red))
    
    Text("")
        .sheet(isPresented: .constant(true)) {
            SheetTemplate(title: "", closeButtonShows: false) {
                FillEditor(fill: fill)
                    .onChange(of: fill) { oldValue, newValue in
                        print("Fill changed to \(newValue)")
                    }
                    .frame(height: 200)
            }
        }
}
