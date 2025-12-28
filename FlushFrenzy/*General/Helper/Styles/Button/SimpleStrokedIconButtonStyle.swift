//
//  SimpleStrokedIconButton.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/27/25.
//

import SwiftUI

struct SimpleStrokedIconButtonStyle: ButtonStyle {
    
    enum Size {
        case small, medium, large
        
        var labelFont: Font {
            switch self {
            case .small: Font.smallBody
            case .medium: Font.body
            case .large: Font.body.weight(.bold)
            }
        }
        
        var iconFont: Font {
            switch self {
            case .small: .system(size: 20, weight: .black)
            case .medium: .system(size: 26, weight: .black)
            case .large: .system(size: 32, weight: .black)
            }
        }
        
        var spacing: CGFloat {
            switch self {
            case .large: 12
            case .medium: 10
            case .small: 8
            }
        }
        
        var iconStrokeWidth: CGFloat {
            switch self {
            case .small, .medium: 2
            case .large: 4
            }
        }
    }
    
    struct StrokedLabelStyle: LabelStyle {
        let size: Size
        let textShows: Bool
        let color: AppColor
        
        func makeBody(configuration: Configuration) -> some View {
            HStack(spacing: size.spacing) {
                configuration.icon
                    .font(size.iconFont)
                    .effectStroke(color.level(50), width: size.iconStrokeWidth)
                
                if textShows {
                    configuration.title
                        .font(size.labelFont)
                }
            }
            .foregroundStyle(color.level(600))
        }
    }
    
    let size: Size
    var textShows = false
    var color: AppColor = .pink
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .labelStyle(
                StrokedLabelStyle(
                    size: size,
                    textShows: textShows,
                    color: color
                ),
            )
            .tapBounce(configuration.isPressed)
            .flushFrenzyDisabled()
            
    }
    
}

#Preview {
    VStack {
        Button("Settings", systemImage: "gear") {
            
        }
        .buttonStyle(SimpleStrokedIconButtonStyle(size: .small, textShows: false))
        
        Button("Delete all settings", systemImage: "trash") {
            
        }
        .buttonStyle(SimpleStrokedIconButtonStyle(size: .medium, textShows: true))
        
        Button("Something else", systemImage: "trash") {
            
        }
        .buttonStyle(SimpleStrokedIconButtonStyle(size: .large, textShows: true))
    }
}
