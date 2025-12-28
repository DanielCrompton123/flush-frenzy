//
//  ShimmerModifier.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 9/26/25.
//

import SwiftUI

fileprivate struct ShimmerModifier: ViewModifier {
    var color: Color = .white.opacity(0.5)
    var rotation: Angle = .degrees(360-45)
    
    var startPoint: UnitPoint = .leading
    var endEdge: UnitPoint = .trailing
    
    var height: CGFloat = 75
    var period: TimeInterval = 2
    var speedFactor: CGFloat = 0.25
    
    @State private var offset: CGSize = .zero
    @State private var contentSize: CGSize = .zero
    
    func body(content: Content) -> some View {
        content
            .onGeometryChange(for: CGSize.self, of: { proxy in
                proxy.size
            }, action: { newValue in
                contentSize = newValue
            })
        
            .overlay {
                Rectangle()
                    .fill(LinearGradient(colors: [.clear, color, .clear], startPoint: .top, endPoint: .bottom))
                    .frame(
                        width: sqrt(contentSize.width*contentSize.width + contentSize.height*contentSize.height),
                        height: height
                    )
                    .offset(offset)
                    .rotationEffect(rotation)
            }
            .mask {
                content
            }
            .onAppear {
                offset = CGSize(width: 0, height: -(contentSize.height / 2) - height)
                
                
                withAnimation(
                    .easeInOut
                        .speed(speedFactor)
                        .delay(period)
                        .repeatForever(autoreverses: false)
                ) {
                    offset = CGSize(width: 0, height: (contentSize.height / 2) + height)
                }
            }
    }

}


extension View {
    @ViewBuilder func shimmer(
        color: Color = .white.opacity(0.5),
        rotation: Angle = .degrees(360-45),
        height: CGFloat = 75,
        period: TimeInterval = 2,
        speedFactor: CGFloat = 0.25
    ) -> some View {
        modifier(ShimmerModifier(color: color, rotation: rotation, height: height, period: period, speedFactor: speedFactor))
    }
}

//MARK: - Preview

#Preview("Toilet - Default shimmer") {
    ZStack {
        Color.black
        
        Image(.toilet)
            .resizable()
            .scaledToFit()
            .frame(width: 300, height: 300)
            .shimmer()
        
    }
}

#Preview("Toilet - Custom shimmer") {
    ToiletView(toilet: .init())
        .frame(height: 200)
        .shimmer(color: AppColor.pink.level(50), height: 120, speedFactor: 0.1)
}

#Preview("Hello") {
    Text("Hello!")
        .font(.system(size: 90, weight: .black))
        .foregroundStyle(.green.gradient)
        .shimmer(color: .white.opacity(0.5), rotation: .degrees(360-45), height: 100, period: 0.5, speedFactor: 0.1)
}


#Preview {
    @Previewable @State var off: CGFloat = 0
    
    Rectangle()
        .frame(width: 200, height: 100)
        .offset(x: off)
        .onTapGesture {
            if off == 0 {off = 200}
            else { off = 0 }
        }
        .animation(.easeInOut, value: off)
        .rotationEffect(.degrees(90))
}
