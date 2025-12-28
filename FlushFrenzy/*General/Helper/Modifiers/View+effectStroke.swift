//
//  StrokedText.swift
//  Build My Calculator
//
//  Created by Daniel Crompton on 10/2/24.
//

import SwiftUI



#Preview("Stroked text") {
    VStack {
        Text("Stroke")
            .effectStroke(.red, width: 10)
    }
    .font(.system(size: 100).weight(.heavy))
    .foregroundStyle(.blue)
}



#Preview("Stroked view") {
    VStack(alignment: .center) {
        Text("Pork on the fork")
        VStack {
            Spacer()
            HStack {
                Spacer()
                Text("Chicken on the knife")
            }
        }
    }
    .frame(height: 300)
    .effectStroke(Color.red, width: 5)
}


extension View {
    func effectStroke<S: ShapeStyle>(_ fill: S, width: CGFloat = 1) -> some View {
        modifier(StrokeModifier(strokeSize: width, strokeColor: fill))
    }
}

fileprivate struct StrokeModifier<S: ShapeStyle>: ViewModifier {
    private let id = UUID()
    
    var strokeSize: CGFloat = 2
    var strokeColor: S
    
    func body(content: Content) -> some View {
        if strokeSize > 0 {
            appliedStrokeBackground(content: content)
        } else {
            content
        }
    }
    
    private func appliedStrokeBackground(content: Content) -> some View {
        content
            .padding(strokeSize * 2)
            .background {
                Rectangle()
                    .foregroundStyle(strokeColor)
                    .mask(alignment: .center) {
                        mask(content: content)
                    }
            }
    }
    
    func mask(content: Content) -> some View {
        Canvas { context, size in
            context.addFilter(.alphaThreshold(min: 0.01))
            if let resolvedView = context.resolveSymbol(id: id) {
                context.draw(resolvedView, at: .init(x: size.width/2, y: size.height/2))
            }
        } symbols: {
            content
                .tag(id)
                .blur(radius: strokeSize)
        }
    }
}
