//
//  Path+fittingInside.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 8/4/25.
//

import SwiftUI



extension Path {
    
    func fittingInside(_ newRect: CGRect) -> Path {
        // Fill the rect with the path by scaling path down/up, (both axis) and translating X and Y
        
        // 1. Translate to origin
        let toOrigin = CGAffineTransform(
            translationX: -boundingRect.minX,
            y: -boundingRect.minY
        )

        // 2. Scale to fit
        let scale = CGAffineTransform(
            scaleX: newRect.width / boundingRect.width,
            y: newRect.height / boundingRect.height
        )

        // 3. Move to destination rect's origin
        let toDestination = CGAffineTransform(
            translationX: newRect.minX,
            y: newRect.minY
        )
        
        // Combine transforms (order matters: last applied first)
        let transform = toOrigin
            .concatenating(scale)
            .concatenating(toDestination)
        
        
        return applying(transform)

    }
    
}

