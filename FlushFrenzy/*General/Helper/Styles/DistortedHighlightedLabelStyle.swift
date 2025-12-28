//
//  DistortedHighlightedLabelStyle.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/29/25.
//

import SwiftUI
import LinearShadow

struct DistortedHighlightedLabelStyle: LabelStyle {
    
    var iconShows = true
    var color = AppColor.pink
    
    
    func makeBody(configuration: Configuration) -> some View {
        HStack(alignment: .firstTextBaseline, spacing: 10) {
            if iconShows {
                configuration.icon
                    .fontWeight(.black)
            }
            configuration.title
        }
        .font(.emphasizedBody)
        .foregroundStyle(.white)
        .padding(.horizontal, 20)
        .padding(.vertical, 10)
        .background {
            Image(.distortedCapsule1)
                .resizable()
                .foregroundStyle(color.level(600))
                .linearShadow(finalOffset: 4, color: color.level(400))
        }
    }
}



#Preview {
    Label("00:12", systemImage: "timer")
        .labelStyle(DistortedHighlightedLabelStyle(iconShows: false))
    
    Label("Fill style", systemImage: "chevron.up.chevron.down")
        .labelStyle(DistortedHighlightedLabelStyle())
}
