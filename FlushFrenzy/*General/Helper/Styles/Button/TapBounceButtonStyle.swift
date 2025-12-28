//
//  TapBounceButtonStyle.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/29/25.
//

import SwiftUI

struct TapBounceButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .tapBounce(configuration.isPressed)
            .flushFrenzyDisabled()
    }
}
