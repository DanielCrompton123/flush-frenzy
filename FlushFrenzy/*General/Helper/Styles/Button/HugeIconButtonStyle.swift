//
//  HugeIconButtonStyle.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/27/25.
//

import SwiftUI


struct HugeIconButtonStyle: ButtonStyle {
    
    var isLessHuge = false
    var color: AppColor = .violet
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .labelStyle(.iconOnly)
            .font(.system(size: isLessHuge ? 36 : 64, weight: .black))
            .foregroundStyle(color.topToBottom(100, 400))
            .effectStroke(color.level(50), width: 4)
            .tapBounce(configuration.isPressed)
            .flushFrenzyDisabled()
            .contentTransition(.symbolEffect(.replace))
    }
}


#Preview {
    @Previewable @State var isOn = false
    VStack {
        Button("", systemImage: "checkmark.circle.fill") { }
            .buttonStyle(HugeIconButtonStyle())
        
        Button("", systemImage: "xmark.circle.fill") { }
            .buttonStyle(HugeIconButtonStyle(isLessHuge: true))
        
        
        Divider()
        
        Button("", systemImage: isOn ? "checkmark.circle.fill" : "xmark.circle.fill") {
            isOn.toggle()
        }
            .buttonStyle(HugeIconButtonStyle(color: isOn ? .violet : .red))
        
    }
}
