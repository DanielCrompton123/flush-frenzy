//
//  View+inverseMask.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/29/25.
//

import SwiftUI



#Preview("Inverse mask") {
    VStack {
        ZStack {
            Rectangle()
                .fill(Color.blue)
                .frame(width: 200, height: 200)
            
            Circle()
                .frame(width: 100, height: 100)
                .foregroundColor(.white)
                .blendMode(.destinationOut)
        }
        .compositingGroup()
        
        
        Rectangle()
            .fill(Color.blue)
            .frame(width: 200, height: 200)
            .inverseMask {
                Circle()
                    .frame(width: 100, height: 100)
            }
    }
}

/// A modifier that applies an inverse mask, hiding content where the mask is opaque and revealing it where the mask is transparent.
struct InverseMask<Mask: View>: ViewModifier {
    let mask: Mask
    
    func body(content: Content) -> some View {
        content
            .overlay(
                mask
                    .blendMode(.destinationOut)
            )
            .compositingGroup()
    }
}

extension View {
    /// Applies an inverse mask to the view, using the provided mask view.
    /// - Parameter mask: A view builder that defines the mask shape.
    /// - Returns: The original view, with an inverse mask applied.
    func inverseMask<Mask: View>(@ViewBuilder _ mask: () -> Mask) -> some View {
        self.modifier(InverseMask(mask: mask()))
    }
}

