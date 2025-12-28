//
//  Font extension.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/27/25.
//

import SwiftUI

extension Font {
    static let title = Font.custom("PoetsenOne-Regular", size: 36, relativeTo: .title)
    static let emphasizedTitle = Font.custom("PoetsenOne-Regular", size: 48, relativeTo: .largeTitle)
    static let emphasizedTitle72 = Font.custom("PoetsenOne-Regular", size: 72, relativeTo: .largeTitle)
    static let headline = Font.custom("PoetsenOne-Regular", size: 24, relativeTo: .headline)
    static let smallHeadline = Font.custom("PoetsenOne-Regular", size: 16, relativeTo: .body)
    static let body = Font.custom("Sniglet-Regular", size: 20, relativeTo: .body)
    static let smallBody = Font.custom("Sniglet-Regular", size: 16, relativeTo: .caption)
    static let emphasizedBody = Font.custom("Sniglet-ExtraBold", size: 24, relativeTo: .headline)
}


#Preview("Font preview") {
    Text("Title")
        .font(.title)
    
    Text("Emphasized title")
        .font(.emphasizedTitle)
    
    Text("Headline")
        .font(.headline)
    
    Text("Body")
        .font(.body)
    
    Text("Small body")
        .font(.smallBody)
    
    Text("Emphasized body")
        .font(.emphasizedBody)
}
