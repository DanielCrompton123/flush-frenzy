//
//  ImageLoadngState.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 7/2/25.
//

import Foundation


enum ImageLoadingState: Equatable {
    case notStarted
    case loading
    case error(String)
    case loaded(Data)
}
