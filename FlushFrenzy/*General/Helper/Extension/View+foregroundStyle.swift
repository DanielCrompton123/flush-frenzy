//
//  View+foregroundStyle.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 9/26/25.
//

import SwiftUI


extension View {
    @ViewBuilder func foregroundStyle(_ style: (some ShapeStyle)?) -> some View {
        if let style {
            foregroundStyle(style)
        } else {
            self
        }
    }
}
