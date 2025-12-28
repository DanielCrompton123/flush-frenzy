//
//  FillImagePickerBody.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 8/3/25.
//

import SwiftUI
import PhotosUI
import LinearShadow

struct FillImagePickerBody: View {
    @Binding var config: FillImagePickerConfig
    
    var body: some View {
        
        Group {
            switch config.loadState {
            case .notStarted:
                
                // MARK: Not started yet
                VStack(spacing: 20) {
                    Image(systemName: "photo.badge.plus.fill")
                        .foregroundStyle(AppColor.pink.level(50))
                    Text("Add an image to see it here!")
                        .foregroundStyle(AppColor.pink.level(100))
                        .font(.body)
                }
                
            case .loading:
                
                // MARK: Loading progress wheel
                ProgressView("Loading image")
                    .font(.body)
                
            case .error(let error):
                
                // MARK: Error label
                Label(error, systemImage: "photo.trianglebadge.exclamationmark.fill")
                    .labelStyle(FlushFrenzyLabelStyle(level: .regular, color: .red))
                
            case .loaded(let data):
                
                // MARK: Loaded image & load error
                if let uiImage = UIImage(data: data) {
                    image(uiImage)
                } else  {
                    Label("Failed to create UIImage from data", systemImage: "photo.trianglebadge.exclamationmark.fill")
                        .labelStyle(FlushFrenzyLabelStyle(level: .regular, color: .red))
                }
            }
            
        }
        
        // MARK: Photo picker and onChange
        
        .photosPicker(
            isPresented: $config.photosPickerShows,
            selection: $config.photosPickerItem,
            matching: .any(of: [
                .depthEffectPhotos,
                    .images,
                    .screenshots,
                    .panoramas
            ])
        )
        .onChange(of: config.photosPickerItem) { old, new in
            loadImageData(from: new)
        }

    }
    
    
    @ViewBuilder private func image(_ uiImage: UIImage) -> some View {
        Image(uiImage: uiImage)
            .resizable()
            .aspectRatio(contentMode: .fill)
            .frame(
                minWidth: 0,
                maxWidth: .infinity,
                minHeight: 0,
                maxHeight: .infinity
            )
            .aspectRatio(16 / 9, contentMode: .fit)
            .clipShape(.rect)
            .mask {
                Image(.distortedRectangle2)
                    .resizable()
            }
            .linearShadow(finalOffset: 4, color: AppColor.pink.level(400))
        
    }
    
    
    private func loadImageData(from pickerItem: PhotosPickerItem?) {
        Task { @MainActor in
            guard let pickerItem else { return }
            
            config.loadState = .loading
            do {
                guard let data = try await pickerItem.loadTransferable(type: Data.self) else {
                    config.loadState = .error("Failed to convert photos picker item to Data")
                    TelemetrySignal.fillEditorImageBodyNoData()
                    return
                }
                config.loadState = .loaded(data)
                config.imageData = data
            } catch {
                TelemetrySignal.fillEditorImageBodyLoadDataFailed(error)
                config.loadState = .error(error.localizedDescription)
            }
        }
    }
    
}
