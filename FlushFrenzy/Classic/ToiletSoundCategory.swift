//
//  ToiletSoundCategory.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/29/25.
//

import SwiftUI

enum ToiletSoundCategory: String, CaseIterable, Codable {
    case toilet = "Toilet", brush = "Brush", paper = "Paper", plunger = "Plunger", burp = "Burp"
    
    var image: Image {
        switch self {
        case .toilet:
            Image(.toilet)
        case .brush:
            Image(.brush)
        case .paper:
            Image(.paper)
        case .plunger:
            Image(.plunger)
        case .burp:
            Image(.burp)
        }
    }
    
    func categoryFolder() -> URL? {
        Bundle.main.url(forResource: self.rawValue, withExtension: nil)
    }
}
