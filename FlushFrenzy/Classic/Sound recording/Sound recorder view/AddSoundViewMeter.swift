//
//  AddSoundViewMeter.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 8/28/25.
//

import SwiftUI
import LinearShadow

struct AddSoundViewMeter: View {
    @Environment(ToiletSoundViewModel.self) private var viewModel
    
    private var recorder: AudioRecorder { viewModel.recorder }
    
    var body: some View {
        GeometryReader { proxy in
            ScrollView(.horizontal) {
                LazyHStack(alignment: .bottom, spacing: 12) {
                    // Loop through the cumulative meters and add to the view as they appear
                    ForEach(Array(recorder.cumulativeNormalizedMeter.enumerated()), id: \.offset) { index, meterReading in
                        let safeMeter = meterReading.isFinite ? meterReading : 0.0
                        let clampedMeter = min(max(safeMeter, 0.0), 1.0)
                        let calculatedHeight = max(30, proxy.size.height * CGFloat(clampedMeter))
                        Capsule()
                            .frame(width: 6, height: calculatedHeight, alignment: .bottom)
                            .foregroundStyle(AppColor.orange.level(500))
                            .transition(.scale(scale: 0, anchor: .bottom))
                    }
                }
            }
            .scrollIndicators(.hidden)
            .scrollDisabled(true)
            .defaultScrollAnchor(.trailing)
            .animation(.default, value: recorder.cumulativeNormalizedMeter)
        }
        .frame(maxHeight: 150)
        .padding(.top, 30)
        .mask {
            Image(.distortedRectangle3)
                .resizable()
                .foregroundStyle(.white)
        }
        .background {
            Image(.distortedRectangle3)
                .resizable()
                .foregroundStyle(.white)
        }
        .linearShadow(finalOffset: 10, color: AppColor.orange.level(600))
    }
}
