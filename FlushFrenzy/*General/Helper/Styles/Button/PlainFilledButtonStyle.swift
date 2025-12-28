//
//  PlainFilledButtonStyle.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/27/25.
//

import SwiftUI
import LinearShadow

struct PlainFilledButtonStyle: ButtonStyle {
    
    enum Size {
        case small, medium
    }
    var size = Size.medium
    var color: AppColor = .pink
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(size == .medium ? .headline : .smallHeadline)
            .fontWeight(.black)
            .foregroundStyle(.white)
            .padding(.horizontal, size == .medium ? 20 : 10)
            .padding(.vertical, size == .medium ? 10 : 4)
            .background {
                RoundedRectangle(cornerRadius: size == .medium ? 18 : 9)
                    .foregroundStyle(color.topToBottom(300, 500))
                    .overlay {
                        RoundedRectangle(cornerRadius: size == .medium ? 18 : 9)
                            .stroke(.white, lineWidth: 1)
                    }
            }
            .linearShadow(finalOffset: size == .medium ? 6 : 4, color: color.level(600))
            .tapBounce(configuration.isPressed)
            .flushFrenzyDisabled()
    }
}


#Preview {
    VStack {
        Button("Done", systemImage: "checkmark.circle.fill") { }
            .buttonStyle(PlainFilledButtonStyle(size: .medium))
        
        Button("Cancel", systemImage: "xmark") { }
            .buttonStyle(PlainFilledButtonStyle(size: .small))
    }
}
