//
//  View+available modifiers.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 9/27/25.
//

import SwiftUI

extension View {
    @ViewBuilder
    func availableToolbarVisibility(_ v: Visibility, for placement: ToolbarPlacement) -> some View {
        if #available(iOS 18.0, *) {
            toolbarVisibility(v, for: placement)
        } else {
            // Fallback for earlier iOS versions
            toolbar(v, for: placement)
        }
    }
}

