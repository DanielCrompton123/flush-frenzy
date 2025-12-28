//
//  ArrowShape.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/28/25.
//

import SwiftUI

/*
 \\\\\\\\\\\
  \         \
   \         \
   /         /
  /         /
 ///////////
 
 */


struct ArrowShape: Shape {
    
    var depth: CGFloat = 0.25
    
    
    func path(in rect: CGRect) -> Path {
        Path { path in
            
            path.move(to: .zero)
            
            path.addLine(to: CGPoint(x: rect.maxX * (1-depth), y: rect.minY))

            path.addLine(to: CGPoint(x: rect.maxX, y: rect.midY))
            
            path.addLine(to: CGPoint(x: rect.maxX * (1-depth), y: rect.maxY))
            
            path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
            
            path.addLine(to: CGPoint(x: rect.maxX * depth, y: rect.midY))
            
            path.closeSubpath()
            
        }
    }
}


#Preview {
    VStack {
        ArrowShape(depth: 0.15)
            .fill(.gray)
            .frame(width: 300, height: 300)
        
        ArrowShape(depth: 0.25)
            .fill(.gray)
            .frame(width: 300, height: 100)
        
        ArrowShape(depth: 0.25)
            .fill(.gray)
            .frame(width: 100, height: 300)
    }
}
