//
//  FillImagePickerConfig.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 8/3/25.
//

import SwiftUI
import PhotosUI

struct FillImagePickerConfig {
    var imageData: Data?
    var photosPickerItem: PhotosPickerItem?
    var photosPickerShows = false
    var loadState: ImageLoadingState = .notStarted
}
