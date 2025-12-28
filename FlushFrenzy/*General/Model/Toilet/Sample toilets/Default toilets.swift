//
//  Default toilets.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 8/6/25.
//

import SwiftUI

extension CustomToilet {
    
    static var testingDefaults: [CustomToilet] { [
        CustomToilet(
            name: "Ruby Red",
            seatFill: Fill(color: CodableColor(from: Color(red: 0.8, green: 0.1, blue: 0.1))),
            cisternFill: Fill(color: CodableColor(from: Color(red: 1.0, green: 0.9, blue: 0.9)))
        ),
        CustomToilet(
            name: "Minty Splash",
            seatFill: Fill(color: CodableColor(from: Color(red: 0.2, green: 0.9, blue: 0.6))),
            cisternFill: Fill(gradient: [CodableColor(from: Color(red: 0.8, green: 1.0, blue: 0.7)), CodableColor(from: Color(red: 0.2, green: 0.7, blue: 0.4))])
        ),
        CustomToilet(
            name: "Blue Lagoon",
            seatFill: Fill(gradient: [CodableColor(from: Color(red: 0.2, green: 0.5, blue: 0.9)), CodableColor(from: Color(red: 0.1, green: 0.9, blue: 1.0))]),
            cisternFill: Fill(color: CodableColor(from: Color(red: 0.7, green: 0.8, blue: 1.0)))
        ),
        CustomToilet(
            name: "Classic Porcelain",
            seatFill: Fill(image: Fill.defaultImage!),
            cisternFill: Fill(color: CodableColor(from: Color(red: 0.95, green: 0.95, blue: 0.92)))
        ),
        CustomToilet(
            name: "Emoji Party!",
            seatFill: Fill(emoji: Emoji(emoji: "🚽", background: CodableColor(from: Color(red: 0.9, green: 0.9, blue: 1.0)))),
            cisternFill: Fill(emoji: Emoji(emoji: "💩", background: CodableColor(from: Color(red: 0.8, green: 1.0, blue: 0.8))))
        ),
        CustomToilet(
            name: "Sunset Dream",
            seatFill: Fill(gradient: [CodableColor(from: Color(red: 1.0, green: 0.6, blue: 0.2)), CodableColor(from: Color(red: 0.8, green: 0.3, blue: 0.4))]),
            cisternFill: Fill(color: CodableColor(from: Color(red: 0.9, green: 0.8, blue: 0.5)))
        ),
        CustomToilet(
            name: "Violet Storm",
            seatFill: Fill(color: CodableColor(from: Color(red: 0.5, green: 0.2, blue: 0.8))),
            cisternFill: Fill(gradient: [CodableColor(from: Color(red: 0.7, green: 0.4, blue: 0.9)), CodableColor(from: Color(red: 0.4, green: 0.2, blue: 0.5))])
        ),
        CustomToilet(
            name: "Happy Face",
            seatFill: Fill(emoji: Emoji(emoji: "😀", background: CodableColor(from: Color(red: 1.0, green: 1.0, blue: 0.5)))),
            cisternFill: Fill(color: CodableColor(from: Color(red: 0.95, green: 0.98, blue: 0.93)))
        )
    ] }
    
}



