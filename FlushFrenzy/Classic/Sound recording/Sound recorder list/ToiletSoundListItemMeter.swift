//
//  ToiletSoundListItemMeter.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 8/28/25.
//

import SwiftUI
import AudioWaveform


struct ToiletSoundListItemMeter: View {
    @State private var generator: StaticAudioWaveformGenerator
    @Environment(ToiletSoundViewModel.self) private var viewModel
    
    init(url: URL) {
        self._generator = State(
            wrappedValue: .init(
                audioURL: url,
                configuration: StaticAudioWaveformConfiguration(
                    spacing: 6,
                    shapeWidth: 10,
                    activeTint: AppColor.pink.level(500),
                    inactiveTint: AppColor.pink.level(50),
                    shape: .capsule
                )
            )
        )
    }
    
    var body: some View {
        #warning("Waveform spills over view bounds due to timeline view, I think. Once played, it remains as isPlaying not set to false. That depoends on players being removed from sound player helper, which never happens.")
        if viewModel.playbackPlayer.isPlaying {
            TimelineView(.animation) { context in
                VStack {
                    content()
                }
            }
        } else {
            content()
        }
    }
    
    
    @ViewBuilder private func content() -> some View {
        StaticAudioWaveformView(
            generator: generator,
            progress: .constant(viewModel.playbackProgress)
        )
        .frame(height: 80)
    }
}

#Preview {
    @Previewable @State var vm = ToiletSoundViewModel()
    
    let url = Bundle.main.urls(forResourcesWithExtension: "wav", subdirectory: "Toilet")!.first!
    
    ToiletSoundListItemMeter(url: url)
        .environment(vm)
}
