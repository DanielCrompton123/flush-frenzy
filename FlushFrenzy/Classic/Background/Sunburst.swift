//
//  Sunburst.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/28/25.
//

import SwiftUI

struct Sunburst: Shape {
    var numSegments = 20
    
    
    func path(in rect: CGRect) -> Path {
        let center = CGPoint(x: rect.midX, y: rect.midY)
        let radius = min(rect.height, rect.width) / 2
        
        // The angle each segment takes up
        // *2 because the angle needs to be shared between the gaps and segments
        let segmentAngle = 360.0 / CGFloat(numSegments * 2)
        
        // Store all the segment paths in an array, then later unite them all to form one shape
        var segmentPaths: [Path] = []
                
        // Add the segments
        for segNum in 0..<numSegments {
            // Start angle starts at -90˚ (north)
            let startAngle = Angle.degrees(-90.0 + (Double(segNum) * segmentAngle * 2.0))
            let endAngle = Angle.degrees(startAngle.degrees + segmentAngle)
            
            segmentPaths.append(
                Path { path in
                    path.move(to: center)
                    path.addArc(
                        center: center,
                        radius: radius,
                        startAngle: startAngle,
                        endAngle: endAngle,
                        clockwise: false
                    )
                    path.closeSubpath()
                }
            )
        }

        // combine all the paths into one path
        let combinedPaths = segmentPaths.reduce(Path()) { partialResult, path in
            partialResult.union(path)
        }
        
        return combinedPaths
    }
}

#Preview("Sunburst exploration") {
    
    VStack {
        Sunburst(numSegments: 20)
        //        .stroke(lineWidth: 2)
            .fill(Color.Pink._50)
            .frame(width: 300, height: 300)
        //        .background(.gray.opacity(0.1))
        
        Sunburst(numSegments: 40)
            .fill(.pink.opacity(0.5))
    }
}

