//
//  Fill.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/30/25.
//

import SwiftUI
import SwiftData

struct Emoji: Equatable, Codable {
    var emoji: String
    var background: CodableColor
}

// PREVIOUS ERROR: Having this as struct does not work
@Model
class Fill: Codable, Equatable  {
    
    //MARK: - Inner types
    enum FillType: CaseIterable, Identifiable, Codable, Equatable {
        case color, gradient, image, emoji
        var id: String { name }
        var name: String {
            switch self {
            case .color: "Color"
            case .gradient: "Gradient"
            case .image: "Image"
            case .emoji: "Emoji pattern"
            }
        }
    }
    
    //MARK: - Properties and defaults
    var fillColor: CodableColor?
    var gradientColors: [CodableColor]?
    var imageData: Data?
    var emoji: Emoji?
    
    var fillType: FillType
    
    static let defaultFill = CodableColor(from: .brown)
    static let defaultGradient = [CodableColor(from: .yellow), CodableColor(from: .brown)]
    static let defaultImage = UIImage(named: "Default toilet background")!.pngData()
    static let defaultEmoji = Emoji(emoji: "💩", background: .init(from: .green))
    
    
    func updateValues() {
        switch fillType {
        case .color:
            fillColor = fillColor ?? Self.defaultFill
        case .gradient:
            gradientColors = gradientColors ?? Self.defaultGradient
        case .image:
            imageData = imageData ?? Self.defaultImage
        case .emoji:
            emoji = emoji ?? Self.defaultEmoji
        }
    }
    
    //MARK: - Init

    init(color: CodableColor) {
        self.fillColor = color
        self.gradientColors = nil
        self.imageData = nil
        self.emoji = nil
        self.fillType = .color
    }
    
    init(gradient: [CodableColor]) {
        self.fillColor = nil
        self.gradientColors = gradient
        self.imageData = nil
        self.emoji = nil
        self.fillType = .gradient
    }
    
    init(image: Data) {
        self.fillColor = nil
        self.gradientColors = nil
        self.imageData = image
        self.emoji = nil
        self.fillType = .image
    }
    
    init(emoji: Emoji) {
        self.fillColor = nil
        self.gradientColors = nil
        self.imageData = nil
        self.emoji = emoji
        self.fillType = .emoji
    }
    
    init(fillColor: CodableColor?, gradientColors: [CodableColor]?, imageData: Data?, emoji: Emoji?) {
        self.fillColor = fillColor
        self.gradientColors = gradientColors
        self.imageData = imageData
        self.emoji = emoji
        
        if fillColor != nil { fillType = .color }
        else if gradientColors != nil { fillType = .gradient }
        else if imageData != nil { fillType = .image }
        else if emoji != nil { fillType = .emoji }
        else { fatalError("All properties are nil") }
    }
    
    
    // MARK: Codable
    
    enum CodingKeys: String, CodingKey {
        case fillColor, gradientColors, imageData, emoji
    }
    
    required init(from decoder: any Decoder) throws {
        let cnt = try decoder.container(keyedBy: CodingKeys.self)
        
        fillColor = try cnt.decodeIfPresent(CodableColor.self, forKey: .fillColor)
        fillType = .color
        
        gradientColors = try cnt.decodeIfPresent([CodableColor].self, forKey: .gradientColors)
        fillType = gradientColors != nil ? .gradient : .color
        
        imageData = try cnt.decodeIfPresent(Data.self, forKey: .imageData)
        fillType = imageData != nil ? .image : .color
        
        emoji = try cnt.decodeIfPresent(Emoji.self, forKey: .emoji)
        fillType = emoji != nil ? .emoji : .color
    }
    
    func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(fillColor, forKey: .fillColor)
        try container.encode(gradientColors, forKey: .gradientColors)
        try container.encode(imageData, forKey: .imageData)
        try container.encode(emoji, forKey: .emoji)
    }
    
}
