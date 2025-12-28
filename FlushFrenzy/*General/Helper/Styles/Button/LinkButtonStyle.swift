//
//  LinkButtonStyle.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 8/28/25.
//

import SwiftUI
import LinearShadow


struct LinkButtonStyle: ButtonStyle {
    
    struct LS: LabelStyle {
        func makeBody(configuration: Configuration) -> some View {
            HStack(spacing: 6) {
                configuration.title
                configuration.icon
            }
        }
    }
    
    var color: AppColor = .pink
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .labelStyle(LS())
            .font(.body)
            .foregroundStyle(color.level(600))
            .padding(.horizontal, 20)
            .padding(.vertical, 6)
            .background {
                Image(.distortedCapsule1)
                    .resizable()
                    .foregroundStyle(.white)
                    .linearShadow(finalOffset: 4, color: color.level(300))
            }
            .tapBounce(configuration.isPressed)
            .flushFrenzyDisabled()
    }
}

