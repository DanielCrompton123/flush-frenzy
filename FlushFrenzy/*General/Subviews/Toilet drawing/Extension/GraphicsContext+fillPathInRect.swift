//
//  GraphicsContext.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 8/4/25.
//

import SwiftUI

extension GraphicsContext {
    
    func fill(_ path: Path, in rect: CGRect, with shading: GraphicsContext.Shading, style: FillStyle = .init()) {
        
        let transformedPath = path.fittingInside(rect)

        // Fill the shape
        self.fill(transformedPath, with: shading, style: style)
        
    }
}


#Preview("draw in rect test") {
    Canvas { ctx, size in
        let path = Circle().path(in: CGRect(origin: .init(x: 100, y: 100), size: CGSize(width: 200, height: 200)))
        
        let rect = CGRect(origin: .init(x: 0, y: 0), size: CGSize(width: 300, height: 300))
        
        ctx.fill(path, in: rect, with: .color(.black))
        ctx.fill(Rectangle().path(in: path.boundingRect), with: .color(.gray.opacity(0.3)))
    }
}

