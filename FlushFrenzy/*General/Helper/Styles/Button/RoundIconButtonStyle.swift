//
//  RoundIconButtonStyle.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/27/25.
//

import SwiftUI
import LinearShadow

struct RoundIconButtonStyle: ButtonStyle {
    
    enum Style {
        case stroked, simplified, shadowed, strokeOnly, shadowStroke
    }
    
    enum Size {
        case medium, large, extraLarge, huge
        
        var labelFontSize: CGFloat {
            switch self {
            case .medium: 20
            case .large: 30
            case .extraLarge: 40
            case .huge: 80
            }
        }
        
        var circleDiameter: CGFloat {
            switch self {
            case .medium: 60
            case .large: 90
            case .extraLarge: 120
            case .huge: 200
            }
        }
        
        var strokeWidth: CGFloat {
            switch self {
            case .medium: 4
            case .extraLarge, .large: 6
            case .huge: 10
            }
        }
        
        var shadowLength: CGFloat {
            switch self {
            case .medium: 4
            case .large, .extraLarge: 6
            case .huge: 10
            }
        }
    }
    
    let style: Style
    var size: Size = .medium
    var color: AppColor = .pink
    
    func makeBody(configuration: Configuration) -> some View {
        withAddedEffects {
            label(configuration: configuration)
                .frame(width: size.circleDiameter,
                       height: size.circleDiameter)
        }
        .tapBounce(configuration.isPressed)
        .flushFrenzyDisabled()
    }
    
    
    private var foreground: some ShapeStyle {
        switch style {
        case .stroked, .simplified, .shadowed, .shadowStroke:
            Color.white
        case .strokeOnly:
            color.level(300)
        }
    }
        
    
    @ViewBuilder private func label(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: size.labelFontSize, weight: .black))
            .labelStyle(.iconOnly)
            .foregroundStyle(foreground)
    }
    
    
    @ViewBuilder private func withAddedEffects<V: View>(@ViewBuilder v: () -> V) -> some View {
        switch style {
            
            // MARK: Stroked
        case .stroked:
            v()
                .background {
                    Image(.distortedCircle1)
                        .resizable()
                        .foregroundStyle(color.level(500))
                    
                    // 2 STROKES (half the width each)
                    // darker tint
                    Image(.distortedCircle1)
                        .resizable()
                        .foregroundStyle(color.level(600))
                        .padding(-size.strokeWidth / 2)
                        .zIndex(-1)
                    
                    // white stroke
                    Image(.distortedCircle1)
                        .resizable()
                        .foregroundStyle(.white)
                        .padding(-size.strokeWidth)
                        .zIndex(-2)
                }
                .padding(size.strokeWidth) // to account for the extra bg strokes
                       
            // MARK: Simplified
        case .simplified:
            v()
                .background {
                    Image(.distortedCircle1)
                        .resizable()
                        .foregroundStyle(color.level(500))
                }
                .padding(style == .simplified ? 0 : 4) // to account for the extra bg strokes
            
                .linearShadow(finalOffset: style == .shadowed ? 4 : 0, color: color.level(600))
            
            // MARK: Shadowed
        case .shadowed:
            v()
                .background {
                    Image(.distortedCircle1)
                        .resizable()
                        .foregroundStyle(color.level(500))
                }
                .linearShadow(finalOffset: size.shadowLength, color: color.level(600))
            
            // MARK: Stroke only
        case .strokeOnly:
            v()
                .background {
                    Image(.distortedCircle1)
                        .resizable()
                        .foregroundStyle(.white)
                    
                    // only darker tint stroke
                    Image(.distortedCircle1)
                        .resizable()
                        .foregroundStyle(foreground)
                        .padding(-size.strokeWidth)
                        .zIndex(-1)
                }
                .padding(size.strokeWidth) // to account for the extra bg strokes
            
            // MARK: ShadowStroke
        case .shadowStroke:
            v()
                .background {
                    Image(.distortedCircle1)
                        .resizable()
                        .foregroundStyle(color.level(500))
                    
                    // white stroke
                    Image(.distortedCircle1)
                        .resizable()
                        .foregroundStyle(.white)
                        .padding(-size.strokeWidth)
                        .zIndex(-1)
                }
                .padding(size.strokeWidth) // to account for the extra bg strokes
                .linearShadow(finalOffset: size.shadowLength, color: color.level(700))
        }
    }
    
}


//MARK: - Previews
#Preview {
    ZStack {
        Color.gray.opacity(0.5)
        
        HStack {
            VStack {
                Text("Medium")
                Button("Close", systemImage: "xmark") { }
                    .buttonStyle(RoundIconButtonStyle(style: .stroked, color: .pink))
                
                Button("Back", systemImage: "arrowshape.left") { }
                    .buttonStyle(RoundIconButtonStyle(style: .simplified, color: .yellow))
                
                Button("checkmark", systemImage: "checkmark") { }
                    .buttonStyle(RoundIconButtonStyle(style: .shadowed, color: .green))
                
                Button("checkmark", systemImage: "xmark") { }
                    .buttonStyle(RoundIconButtonStyle(style: .strokeOnly, color: .red))
                
                Button("checkmark", systemImage: "xmark") { }
                    .buttonStyle(RoundIconButtonStyle(style: .shadowStroke, color: .red))
            }
            .background(.gray)
            
            
            VStack {
                Text("Large")
                Button("Close", systemImage: "xmark") { }
                    .buttonStyle(RoundIconButtonStyle(style: .stroked, size: .large, color: .pink))
                
                Button("Back", systemImage: "arrowshape.left") { }
                    .buttonStyle(RoundIconButtonStyle(style: .simplified, size: .large, color: .yellow))
                
                Button("checkmark", systemImage: "checkmark") { }
                    .buttonStyle(RoundIconButtonStyle(style: .shadowed, size: .large, color: .green))
                
                Button("checkmark", systemImage: "xmark") { }
                    .buttonStyle(RoundIconButtonStyle(style: .strokeOnly, size: .large, color: .red))
                Button("checkmark", systemImage: "xmark") { }
                    .buttonStyle(RoundIconButtonStyle(style: .shadowStroke, size: .large, color: .red))
            }
            .background(.gray)
            
            VStack {
                Text("Extra large")
                Button("Close", systemImage: "xmark") { }
                    .buttonStyle(RoundIconButtonStyle(style: .stroked, size: .extraLarge, color: .pink))
                
                Button("Back", systemImage: "arrowshape.left") { }
                    .buttonStyle(RoundIconButtonStyle(style: .simplified, size: .extraLarge, color: .yellow))
                
                Button("checkmark", systemImage: "checkmark") { }
                    .buttonStyle(RoundIconButtonStyle(style: .shadowed, size: .extraLarge, color: .green))
                
                Button("checkmark", systemImage: "xmark") { }
                    .buttonStyle(RoundIconButtonStyle(style: .strokeOnly, size: .extraLarge, color: .red))
                
                Button("checkmark", systemImage: "xmark") { }
                    .buttonStyle(RoundIconButtonStyle(style: .shadowStroke, size: .extraLarge, color: .red))
            }
            .background(.gray)
            
            
            VStack {
                Text("Huge")
                Button("Close", systemImage: "xmark") { }
                    .buttonStyle(RoundIconButtonStyle(style: .stroked, size: .huge, color: .pink))
                
                Button("Back", systemImage: "arrowshape.left") { }
                    .buttonStyle(RoundIconButtonStyle(style: .simplified, size: .huge, color: .yellow))
                
                Button("checkmark", systemImage: "checkmark") { }
                    .buttonStyle(RoundIconButtonStyle(style: .shadowed, size: .huge, color: .green))
                
                Button("checkmark", systemImage: "xmark") { }
                    .buttonStyle(RoundIconButtonStyle(style: .strokeOnly, size: .huge, color: .red))
                
                Button("checkmark", systemImage: "xmark") { }
                    .buttonStyle(RoundIconButtonStyle(style: .shadowStroke, size: .huge, color: .red))
            }
            .background(.gray)


        }
    }
}


// MARK: Huge
#Preview("Huge model") {
    Image(.distortedCircle1)
        .resizable()
        .scaledToFit()
        .foregroundStyle(AppColor.orange.level(500))
        .frame(maxWidth: 200, maxHeight: 200)
        .overlay {
            Image(systemName: "microphone")
                .font(.system(size: 80, weight: .black))
                .foregroundStyle(.white)
                .contentTransition(.symbolEffect(.replace))
        }
    
        .padding(10)
        .background {
            Image(.distortedCircle1)
                .resizable()
                .scaledToFit()
                .foregroundStyle(.white)
        }
        .linearShadow(finalOffset: 10, color: AppColor.orange.level(600))
}


// MARK: Large
#Preview("large") {
    Image(.distortedCircle1)
        .resizable()
        .scaledToFit()
        .foregroundStyle(.white)
        .frame(width: 90, height: 90)
        .overlay {
            Image(systemName: "xmark")
                .font(.system(size: 30, weight: .black))
                .foregroundStyle(AppColor.red.level(300))
        }
    
        .padding(6)
        .background {
            Image(.distortedCircle1)
                .resizable()
                .scaledToFit()
                .foregroundStyle(AppColor.red.level(300))
        }
        .linearShadow(finalOffset: 6, color: .white)
}


// MARK: Extra-large
#Preview("Extra-large") {
    Image(.distortedCircle1)
        .resizable()
        .scaledToFit()
        .foregroundStyle(.white)
        .frame(width: 120, height: 120)
        .overlay {
            Image(systemName: "pause.fill")
                .font(.system(size: 40, weight: .black))
                .foregroundStyle(AppColor.orange.level(500))
        }
    
        .padding(6)
        .background {
            Image(.distortedCircle1)
                .resizable()
                .scaledToFit()
                .foregroundStyle(AppColor.orange.level(500))
        }
        .linearShadow(finalOffset: 6, color: .white)
}
