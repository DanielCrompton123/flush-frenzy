//
//  AppColor.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/28/25.
//

import SwiftUI


enum AppColor: String, Hashable {
    case red="Red",
         orange="Orange",
         yellow="Yellow",
         green="Green",
         blue="Blue",
         purple="Purple",
         violet="Violet",
         gray="Gray",
         pink="Pink"
    
    func level(_ level: Int) -> Color {
        Color(rawValue + "/" + String(level))
    }
    
    func topToBottom(_ levels: Int...) -> LinearGradient {
        LinearGradient(colors: levels.map { self.level($0) },
                       startPoint: .top,
                       endPoint: .bottom)
    }
}
