//
//  View+disabled.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 7/1/25.
//

import SwiftUI

fileprivate struct FlushFrenzyDisabledModifier: ViewModifier {
    @Environment(\.isEnabled) private var isEnabled
    
    
    func body(content: Content) -> some View {
        content
            .grayscale(isEnabled ? 0 : 1)
            .opacity(isEnabled ? 1 : 0.75)
            .scaleEffect(isEnabled ? 1 : 0.9)
    }
}


extension View {
    @ViewBuilder func flushFrenzyDisabled() -> some View {
        modifier(FlushFrenzyDisabledModifier())
    }
}
