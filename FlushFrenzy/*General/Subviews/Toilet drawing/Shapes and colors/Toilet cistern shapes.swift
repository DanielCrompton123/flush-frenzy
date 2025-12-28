//
//  Toilet cistern shapes.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 8/4/25.
//

import SwiftUI


extension ToiletView {
    
    static let cisternMainPath = Path { path in
        path.addLines([
            CGPoint(x: 180.649, y: 207.418),
            CGPoint(x: 464.657, y: 207.418),
            CGPoint(x: 447.649, y: 341.444)
        ])
        path.addCurve(to: CGPoint(x: 434.974, y: 354.351),
                      control1: CGPoint(x: 446.709, y: 348.863),
                      control2: CGPoint(x: 441.318, y: 354.351))
        path.addLine(to: CGPoint(x: 210.331, y: 354.351))
        path.addCurve(to: CGPoint(x: 197.655, y: 341.444),
                      control1: CGPoint(x: 203.986, y: 354.351),
                      control2: CGPoint(x: 198.597, y: 348.863))
        path.addLine(to: CGPoint(x: 180.649, y: 207.418))
        path.closeSubpath()

        path.move(to: CGPoint(x: 439.116, y: 224.835))
        path.addLine(to: CGPoint(x: 397.283, y: 227.484))
        path.addCurve(to: CGPoint(x: 389.381, y: 237.244),
                      control1: CGPoint(x: 392.301, y: 227.8),
                      control2: CGPoint(x: 388.653, y: 232.305))
        path.addCurve(to: CGPoint(x: 399.763, y: 244.307),
                      control1: CGPoint(x: 390.109, y: 242.182),
                      control2: CGPoint(x: 394.903, y: 245.444))
        path.addLine(to: CGPoint(x: 440.581, y: 234.773))
        path.addCurve(to: CGPoint(x: 444.421, y: 229.13),
                      control1: CGPoint(x: 443.134, y: 234.177),
                      control2: CGPoint(x: 444.803, y: 231.723))
        path.addCurve(to: CGPoint(x: 439.44, y: 224.824),
                      control1: CGPoint(x: 444.054, y: 226.643),
                      control2: CGPoint(x: 441.92, y: 224.824))
        path.addCurve(to: CGPoint(x: 439.116, y: 224.835),
                      control1: CGPoint(x: 439.332, y: 224.824),
                      control2: CGPoint(x: 439.224, y: 224.827))
        path.closeSubpath()
    }
    
    
    static let cisternShadow1Path = Path { path in
        path.addLines([
            CGPoint(x: 197.655, y: 341.444),
            CGPoint(x: 180.649, y: 207.418),
            CGPoint(x: 185.972, y: 207.418),
            CGPoint(x: 186.321, y: 207.407),
            CGPoint(x: 186.324, y: 207.418),
            CGPoint(x: 464.657, y: 207.418),
            CGPoint(x: 463.868, y: 213.64),
            CGPoint(x: 187.782, y: 213.64)
        ])
        path.addCurve(to: CGPoint(x: 205.815, y: 273.293),
                      control1: CGPoint(x: 190.592, y: 225.265),
                      control2: CGPoint(x: 197.239, y: 251.092))
        path.addCurve(to: CGPoint(x: 270.077, y: 329.882),
                      control1: CGPoint(x: 210.655, y: 285.824),
                      control2: CGPoint(x: 223.533, y: 321.947))
        path.addCurve(to: CGPoint(x: 447.443, y: 342.706),
                      control1: CGPoint(x: 328.468, y: 339.837),
                      control2: CGPoint(x: 407.039, y: 344.253))
        path.addCurve(to: CGPoint(x: 434.974, y: 354.351),
                      control1: CGPoint(x: 446.085, y: 349.477),
                      control2: CGPoint(x: 440.953, y: 354.351))
        path.addLine(to: CGPoint(x: 210.331, y: 354.351))
        path.addCurve(to: CGPoint(x: 197.655, y: 341.444),
                      control1: CGPoint(x: 203.986, y: 354.351),
                      control2: CGPoint(x: 198.597, y: 348.863))
        path.closeSubpath()
    }

    
    static let cisternHighlight1Path = Path { path in
        path.move(to: CGPoint(x: 410.805, y: 226.627))
        path.addCurve(to: CGPoint(x: 277.137, y: 207.418),
                      control1: CGPoint(x: 363.806, y: 213.303),
                      control2: CGPoint(x: 303.391, y: 237.524))
        path.addLine(to: CGPoint(x: 464.657, y: 207.418))
        path.addLine(to: CGPoint(x: 454.109, y: 290.538))
        path.addCurve(to: CGPoint(x: 430.788, y: 237.061),
                      control1: CGPoint(x: 442.485, y: 281.39),
                      control2: CGPoint(x: 446.489, y: 252.934))
        path.addLine(to: CGPoint(x: 440.581, y: 234.773))
        path.addCurve(to: CGPoint(x: 444.421, y: 229.13),
                      control1: CGPoint(x: 443.134, y: 234.177),
                      control2: CGPoint(x: 444.803, y: 231.723))
        path.addCurve(to: CGPoint(x: 439.44, y: 224.824),
                      control1: CGPoint(x: 444.054, y: 226.643),
                      control2: CGPoint(x: 441.92, y: 224.824))
        path.addCurve(to: CGPoint(x: 439.116, y: 224.835),
                      control1: CGPoint(x: 439.332, y: 224.824),
                      control2: CGPoint(x: 439.224, y: 224.827))
        path.addLine(to: CGPoint(x: 410.805, y: 226.627))
        path.closeSubpath()
    }

    
    
    //MARK: - Colors and gradients
    
    static let cisternShadow1Color = Color.black.opacity(0.0375)
    static let cisternHighlight1Color = Color.white.opacity(0.1)
}
