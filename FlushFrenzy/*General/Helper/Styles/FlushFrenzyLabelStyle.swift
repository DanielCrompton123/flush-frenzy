//
//  FlushFrenzyLabelStyle.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/28/25.
//

import SwiftUI

struct FlushFrenzyLabelStyle: LabelStyle {
    
    enum Level {
        case heading, regular
        
        var font: Font {
            switch self {
            case .regular: .body
            case .heading: .headline
            }
        }
    }
    var level: Level = .regular
    var color: AppColor? = AppColor.pink
    
    func makeBody(configuration: Configuration) -> some View {
        HStack(spacing: 10) {
            configuration.icon
                .fontWeight(.black)
            
            configuration.title
        }
        .font(level.font)
        .multilineTextAlignment(.center)
        .foregroundStyle(color?.level(600)) // my override taking in an optional
    }
}



#Preview {
    VStack {
        Label("Vibrations", systemImage: "iphone.gen3.radiowaves.left.and.right")
            .labelStyle(FlushFrenzyLabelStyle(level: .regular))
        Label("Change your age", systemImage: "figure.and.child.holdinghands")
            .labelStyle(FlushFrenzyLabelStyle(level: .heading, color: .green))
        Label("Overlapping sounds", systemImage: "hifispeaker.2.fill")
            .labelStyle(FlushFrenzyLabelStyle(level: .regular, color: .red))
    }
}
