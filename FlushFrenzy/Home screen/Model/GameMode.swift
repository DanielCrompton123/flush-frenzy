//
//  GameMode.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/27/25.
//

import SwiftUI

struct GameMode: Identifiable, Hashable, Equatable {
    let id = UUID()
    let name: String
    let image: Image
    let description: String
    let color: AppColor
    
    static func == (lhs: GameMode, rhs: GameMode) -> Bool {
        return lhs.id == rhs.id &&
            lhs.name == rhs.name &&
            lhs.description == rhs.description &&
            lhs.color == rhs.color
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
        hasher.combine(name)
        hasher.combine(description)
        hasher.combine(color)
    }
    
    static let classic = GameMode(
        name: "Classic mode",
        image: Image(.classic),
        description: "Explore the bathroom and make it noisy: get ready to tap, burp, splash & laugh!",
        color: .pink
    )
    
    
    static let all = [classic]
}
