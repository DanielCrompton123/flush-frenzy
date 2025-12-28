//
//  FlushFrenzyTextFieldStyle.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/29/25.
//

import SwiftUI
import LinearShadow



@MainActor
struct FlushFrenzyTextFieldStyle: @MainActor TextFieldStyle {
    
    enum Size {
        case regular, large
        
        var font: Font {
            switch self {
            case .regular:
                    .emphasizedBody
            case .large:
                    .emphasizedTitle
            }
        }
        
        var shape: AnyShape {
            switch self {
            case .regular:
                    AnyShape(Capsule())
            case .large:
                AnyShape(RoundedRectangle(cornerRadius: 25))
            }
        }
        
        func bgColor(_ color: AppColor) -> Color {
            switch self {
            case .regular:
                    .white
            case .large:
                color.level(50)
            }
        }
    }
    
    
    let size: Size
    var color = AppColor.pink
    
    
    func _body(configuration: TextField<_Label>) -> some View {
        configuration
            .font(size.font)
            .foregroundStyle(color.level(600))
            .padding(.horizontal, 18)
            .padding(.vertical, 8)
            .background(size.bgColor(color), in: size.shape)
            .linearShadow(finalOffset: 4, color: color.level(400))
            .tint(color.level(400))
    }
    
}


#Preview {
    @Previewable @State var t1 = "Squeaky fart"
    @Previewable @State var t2 = "Daniel C"
    
    
    VStack {
        TextField("Name", text: $t1)
            .textFieldStyle(FlushFrenzyTextFieldStyle(size: .regular))
        TextField("Name", text: $t2)
            .textFieldStyle(FlushFrenzyTextFieldStyle(size: .large))
    }
    .padding()
    .multilineTextAlignment(.center)
}
