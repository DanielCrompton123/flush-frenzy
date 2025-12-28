//
//  FlushFrenzyColorPicker.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/29/25.
//

import SwiftUI



struct FlushFrenzyColorPicker: View {
    @Binding var selection: Color
    var color: AppColor = .pink
    var allowsOpacity = false
    
    init(selection: Binding<Color>, color: AppColor = .pink, allowsOpacity: Bool = false) {
        self._selection = selection
        self.color = color
        self.allowsOpacity = allowsOpacity
    }
    init(selection: Binding<CodableColor>, color: AppColor = .pink, allowsOpacity: Bool = false) {
        self._selection = Binding {
            selection.wrappedValue.swiftUI
        } set: {
            selection.wrappedValue = .init(from: $0)
        }
        self.color = color
        self.allowsOpacity = allowsOpacity
    }
    
    var body: some View {
        
        ZStack {
            // ORIGINAL COLOR PICKER
            // Start with the original SwiftUI color picker on the bottom (scaled up) that receives taps.
            // For this disable hit testing for the circle
            
            ColorPicker("Choose a color", selection: $selection, supportsOpacity: allowsOpacity)
                .labelsHidden()
                .scaleEffect(2)
            
            
            // MAIN COLOR PICKER
            circle
                .foregroundStyle(selection)
                .allowsHitTesting(false)
            
            // OVERLAY THE LINEAR INNER SHADOW
            circle
                .foregroundStyle(color.level(600))
                .opacity(0.5)
                .inverseMask {
                    circle
                        .offset(x: 4, y: 4)
                }
                .allowsHitTesting(false)
        }
        .effectStroke(color.level(50), width: 1.5)
    }
    
    
    @ViewBuilder private var circle: some View {
        // Extract the circle shape as we'll need to reprat it multiple times for the inner shadow effect
        Image(.distortedCircle1)
            .resizable()
            .frame(width: 60, height: 60)

    }
}


#Preview("Color picker") {
    @Previewable @State var c = Color.red
    
    FlushFrenzyColorPicker(selection: $c)
}

