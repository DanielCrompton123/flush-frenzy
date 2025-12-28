//
//  DeleteSlider.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/28/25.
//

import SwiftUI
import ButtonSlider
import LinearShadow

struct DeleteSlider: View {
    var text = "Swipe to delete..."
    var icon = "trash"
    let delete: () -> ()
    
    var body: some View {
        SliderButton(
            configuration: sliderButtonConfig,
            size: .custom(64),
            latchesOn: false,
            contentsClipped: true,
            foregroundClipped: true,
            onComplete: delete
        )
        .background {
            // STROKE
            Image(.distortedCapsule1)
                .resizable()
                .foregroundStyle(Color.Red._200)
                .padding(-2)
        }
        .padding(2) // to account for stroke

    }
    
    
    private var sliderButtonConfig: SliderButtonConfiguration {
        SliderButtonConfiguration(
            background: {
                
                // SLIDE TO DELETE TEXT
                Text(text)
                    .font(.smallBody)
                    .foregroundStyle(Color.Red._100)
                
            },
            foreground: {
                                
                HStack(spacing: 0) {
                    ForEach(0..<4) {_ in
                        ArrowShape(depth: 0.5)
                            .fill(Color.Red._500)
                    }
                }
                
            },
            track: {
                
                // TRACK - STROKED RED CAPSULE
                Image(.distortedCapsule1)
                    .resizable()
                    .foregroundStyle(Color.Red._600)
                
            },
            knob: {
                // KNOB - CIRCLE WITH ICON OVERLAIED
                Image(.distortedCircle1)
                    .resizable()
                    .aspectRatio(1, contentMode: .fit)
                    .foregroundStyle(Color.Red._100)
                
                    .overlay {
                        Image(systemName: icon)
                            .font(.system(size: 16, weight: .black))
                            .foregroundStyle(Color.Red._700)
                    }
                    
                    .linearShadow(finalOffset: 4, color: Color.Red._700)
                
                    .padding(12)
            }

        )
    }
}



#Preview {
    DeleteSlider { }
        .frame(width: 300)
}
