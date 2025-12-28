//
//  SoiletButtonSound.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/29/25.
//

import SwiftUI
import LinearShadow

struct ToiletButtonStyle: ButtonStyle {
    var color: AppColor = .pink
    var isPlain = false
        
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .labelStyle(.iconOnly)
            .effectStroke(.white, width: isPlain ? 0 : 1)
            .linearShadow(
                finalOffset: isPlain ? 0 : 8,
                color: color.level(600)
            )
            .contentShape(.rect)
            .tapBounce(configuration.isPressed)
            .flushFrenzyDisabled()
    }
    
}
