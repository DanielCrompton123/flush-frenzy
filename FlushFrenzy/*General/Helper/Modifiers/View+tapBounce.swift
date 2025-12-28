//
//  View+tapBounce.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/28/25.
//

import SwiftUI


struct TapBounceViewModifier: ViewModifier {
    let isPressed: Bool
    
    func body(content: Content) -> some View {
        content
            .scaleEffect(isPressed ? 0.7 : 1)
            .brightness(isPressed ? 0.2 : 0)
            .rotationEffect(.degrees(isPressed ? -4 : 0))
//            .animation(.bouncy(duration: 0.25, extraBounce: 0.35), value: isPressed)
            .animation(.interactiveSpring(duration: 0.25, extraBounce: 0.5), value: isPressed)
    }
}


extension View {
    @ViewBuilder func tapBounce(_ isPressed: Bool) -> some View {
        modifier(TapBounceViewModifier(isPressed: isPressed))
    }
}


#Preview {
    Button("", systemImage: "square") { }
        .buttonStyle(CardIconButtonStyle(size: .large))
}
