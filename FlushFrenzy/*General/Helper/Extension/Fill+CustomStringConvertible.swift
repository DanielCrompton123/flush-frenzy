//
//  Fill+CustomStringConvertible.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 10/4/25.
//

import Foundation

extension CustomToilet: CustomStringConvertible {
    var description: String {
        "CustomToilet(name: \(name), seatFill: \(String(describing: seatFill)), cisternFill: \(cisternFill), creationDate: \(creationDate)"
    }
}

extension Fill: CustomStringConvertible {
    var description: String {
        let a: String = switch fillType {
        case .color:
            self.fillColor?.hex() ?? "No hex"
        case .gradient:
            self.gradientColors?.map { $0.hex() }.joined(separator: ", ") ?? "No colors"
        case .image:
            self.imageData == nil ? "No data" : String(describing: self.imageData!)
        case .emoji:
            "\(self.emoji?.emoji ?? "No emoji") on background \(self.emoji?.background.hex() ?? "No background")"
        }
        return "\(fillType.name) -- \(a)"
    }
}
