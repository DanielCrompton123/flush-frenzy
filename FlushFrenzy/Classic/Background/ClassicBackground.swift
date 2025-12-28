//
//  ClassicBackground.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/29/25.
//

import SwiftUI

struct ClassicBackground: View {
    
    @State private var screenSize = CGSize.zero
    
    private var sunburstDiameter: CGFloat {
        // Use the width and height of the screen to calculate the diagonal (hypotenuse) distance
        // Use Pythagoras theory
        CGFloat(sqrt( pow(screenSize.width, 2) + pow(screenSize.height, 2) ))
    }
    
    var body: some View {
        
        
        GeometryReader { geom in
            // BG GRADIENT
            AppColor.pink.topToBottom(50, 200)
                .overlay {
                    // Use overlay to avoid the zstack bounds being expanded
                    
                    // BG SUN-RAYS
                    Sunburst(numSegments: 25)
                        .fill(Color.Pink._600)
                        .opacity(0.1)
                        .frame(width: sunburstDiameter, height: sunburstDiameter)
                }
                .onAppear {
                    screenSize = geom.size
                }
            
        }
        .ignoresSafeArea()
    }
}

#Preview {
    ClassicBackground()
}
