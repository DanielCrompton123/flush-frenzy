//
//  CardIconButtonStyle.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/27/25.
//

import SwiftUI
import LinearShadow

struct CardIconButtonStyle: ButtonStyle {
    
    enum Size {
        case small, large
        
        var cornerRadius: CGFloat {
            switch self {
            case .small: 12
            case .large: 16
            }
        }
        
        var fontSize: CGFloat {
            switch self {
            case .small: 20
            case .large: 36
            }
        }
        
        var minHeight: CGFloat {
            switch self {
            case .small: 32
            case .large: 50
            }
        }
    }
    let size: Size
    var color = AppColor.red
    var isSimplified = true
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .labelStyle(.iconOnly)
            .foregroundStyle(.white)
            .font(.system(size: size.fontSize, weight: .black))
            .frame(minHeight: size.minHeight)
            .padding(.vertical, 4)
            .padding(.horizontal, 20)
            .background(color.level(500), in: .rect(cornerRadius: size.cornerRadius))
            .background {
                if !isSimplified {
                    RoundedRectangle(cornerRadius: size.cornerRadius)
                        .stroke(color.level(50), lineWidth: size == .large ? 4 : 2)
                }
            }
            .linearShadow(finalOffset: size == .small ? 4 : 6, color: isSimplified ? .clear : color.level(600))
        
            .tapBounce(configuration.isPressed)
            .flushFrenzyDisabled()
    }
}


#Preview {
    VStack {
        Button("Play", systemImage: "ellipsis") {
            
        }
        .buttonStyle(CardIconButtonStyle(size: .small))
        
        Button("Play", systemImage: "ellipsis") {
            
        }
        .buttonStyle(CardIconButtonStyle(size: .small, isSimplified: false))
        
        
        Button("Play", systemImage: "checkmark.circle.fill") {
            
        }
        .buttonStyle(CardIconButtonStyle(size: .large))
        
        Button("Play", systemImage: "checkmark.circle.fill") {
            
        }
        .buttonStyle(CardIconButtonStyle(size: .large, color: .pink, isSimplified: false))
    }
    .tint(Color.Red._600)
}
