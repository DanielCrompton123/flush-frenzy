//
//  File.swift
//  FillPicker
//
//  Created by Daniel Crompton on 6/30/25.
//

import SwiftUI


public struct CodableColor: Codable, Equatable, Hashable, CustomStringConvertible, Sendable {
    let red: Double
    let green: Double
    let blue: Double
    let alpha: Double
    
    public init(red: Double, green: Double, blue: Double, alpha: Double) {
        self.red = red
        self.green = green
        self.blue = blue
        self.alpha = alpha
    }
    
    public init(from swiftUI: Color, in env: EnvironmentValues = EnvironmentValues()) {
        let resolved = swiftUI.resolve(in: env)
        self.red = Double(resolved.red)
        self.green = Double(resolved.green)
        self.blue = Double(resolved.blue)
        self.alpha = Double(resolved.opacity)
    }
    
    public var swiftUI: Color {
        Color(red: red, green: green, blue: blue, opacity: alpha)
    }
    
    func hex() -> String {
        let r = Int(round(red * 255))
        let g = Int(round(green * 255))
        let b = Int(round(blue * 255))
        let a = Int(round(alpha * 255))
        return String(format: "#%02X%02X%02X%02X", r, g, b, a)
    }
    
    public var description: String { hex() }
}
