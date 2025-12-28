//
//  ToiletSeatShape.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 8/4/25.
//

import SwiftUI


extension ToiletView {
    
    static let seatPath = Path { path in
        path.move(to: CGPoint(x: 174.293, y: 405.706))
        path.addCurve(to: CGPoint(x: 322.653, y: 349.358),
                      control1: CGPoint(x: 174.293, y: 374.586),
                      control2: CGPoint(x: 240.716, y: 349.358))
        path.addCurve(to: CGPoint(x: 471.012, y: 405.706),
                      control1: CGPoint(x: 404.589, y: 349.358),
                      control2: CGPoint(x: 471.012, y: 374.586))
        path.addCurve(to: CGPoint(x: 322.653, y: 462.054),
                      control1: CGPoint(x: 471.012, y: 436.826),
                      control2: CGPoint(x: 404.589, y: 462.054))
        path.addCurve(to: CGPoint(x: 174.293, y: 405.706),
                      control1: CGPoint(x: 240.716, y: 462.054),
                      control2: CGPoint(x: 174.293, y: 436.826))
        path.closeSubpath()

        path.move(to: CGPoint(x: 217.802, y: 403.923))
        path.addCurve(to: CGPoint(x: 322.652, y: 437.09),
                      control1: CGPoint(x: 217.802, y: 422.228),
                      control2: CGPoint(x: 264.784, y: 437.09))
        path.addCurve(to: CGPoint(x: 427.502, y: 403.923),
                      control1: CGPoint(x: 380.521, y: 437.09),
                      control2: CGPoint(x: 427.502, y: 422.228))
        path.addCurve(to: CGPoint(x: 322.652, y: 370.756),
                      control1: CGPoint(x: 427.502, y: 385.618),
                      control2: CGPoint(x: 380.521, y: 370.756))
        path.addCurve(to: CGPoint(x: 217.802, y: 403.923),
                      control1: CGPoint(x: 264.784, y: 370.756),
                      control2: CGPoint(x: 217.802, y: 385.618))
        path.closeSubpath()
    }
    

    static let seatShadowPath = Path { path in
        path.move(to: CGPoint(x: 174.293, y: 405.706))
        path.addCurve(to: CGPoint(x: 322.653, y: 349.358),
                      control1: CGPoint(x: 174.293, y: 374.586),
                      control2: CGPoint(x: 240.716, y: 349.358))
        path.addCurve(to: CGPoint(x: 471.012, y: 405.706),
                      control1: CGPoint(x: 404.589, y: 349.358),
                      control2: CGPoint(x: 471.012, y: 374.586))
        path.addCurve(to: CGPoint(x: 322.653, y: 462.054),
                      control1: CGPoint(x: 471.012, y: 436.826),
                      control2: CGPoint(x: 404.589, y: 462.054))
        path.addCurve(to: CGPoint(x: 174.293, y: 405.706),
                      control1: CGPoint(x: 240.716, y: 462.054),
                      control2: CGPoint(x: 174.293, y: 436.826))
        path.closeSubpath()

        path.move(to: CGPoint(x: 178.802, y: 403.923))
        path.addCurve(to: CGPoint(x: 322.652, y: 457.09),
                      control1: CGPoint(x: 178.802, y: 433.267),
                      control2: CGPoint(x: 243.259, y: 457.09))
        path.addCurve(to: CGPoint(x: 466.502, y: 403.923),
                      control1: CGPoint(x: 402.045, y: 457.09),
                      control2: CGPoint(x: 466.502, y: 433.267))
        path.addCurve(to: CGPoint(x: 322.652, y: 350.756),
                      control1: CGPoint(x: 466.502, y: 374.579),
                      control2: CGPoint(x: 402.045, y: 350.756))
        path.addCurve(to: CGPoint(x: 178.802, y: 403.923),
                      control1: CGPoint(x: 243.259, y: 350.756),
                      control2: CGPoint(x: 178.802, y: 374.579))
        path.closeSubpath()
    }
    
    
    //MARK: - Colors
    
    static let seatShadowGradient = LinearGradient(
        gradient: Gradient(stops: [
            Gradient.Stop(color: Color(red: 0.5176, green: 0.4863, blue: 0.5176).opacity(0.2), location: 0),
            Gradient.Stop(color: Color(red: 0.5882, green: 0.5804, blue: 0.5882).opacity(0.2), location: 0.49),
            Gradient.Stop(color: Color(white: 0.6118).opacity(0.2), location: 1)
        ]),
        startPoint: UnitPoint(x: 26.4355, y: 258.0955), endPoint: UnitPoint(x: 323.1525, y: 258.0955)
    )
}
