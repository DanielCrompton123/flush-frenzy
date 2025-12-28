//
//  View+flushFrenzyPopover.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 8/30/25.
//

import SwiftUI


struct FlushFrenzyPopover: ViewModifier {
    func body(content: Content) -> some View {
        content
            .presentationCompactAdaptation(.popover)
            .presentationBackground(AppColor.pink.level(50))
            .presentationCornerRadius(25)
            .padding(20)
    }
}
extension View {
    @ViewBuilder func flushFrenzyPopover() -> some View {
        modifier(FlushFrenzyPopover())
    }
}
