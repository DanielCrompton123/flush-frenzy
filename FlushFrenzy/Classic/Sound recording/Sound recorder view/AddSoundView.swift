//
//  AddSoundView.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 8/10/25.
//

import SwiftUI
import LinearShadow
internal import UniformTypeIdentifiers

struct AddSoundView: View {
    
    @Environment(ToiletSoundViewModel.self) private var viewModel
    
    @Environment(\.modelContext) private var context
    
    private var recorder: AudioRecorder { viewModel.recorder }
    
    @State private var pauseButtonWidth: CGFloat = 0
    @State private var navigatesToMySounds = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                // MARK: Background
                AppColor.pink.level(50)
                    .ignoresSafeArea()
                
                VStack {
                    
                    // MARK: My toilet sounds button
                    Button("My toilet sounds", systemImage: "chevron.right") {
                        navigatesToMySounds = true
                    }
                    .buttonStyle(LinkButtonStyle())
                    .frame(maxWidth: .infinity, alignment: .trailing)
                    
                    Spacer()
                    
                    // MARK: Record button
                    Button(recorder.state == .recording ? "Done" : "Record",
                           systemImage: recorder.state == .recording ? "checkmark" : recordIcon,
                           action: viewModel.record)
                    .buttonStyle(RoundIconButtonStyle(style: .shadowStroke, size: .huge, color: .orange))
                    
                    // MARK: Time string
                    time()
                    
                    // MARK: Meter
                    AddSoundViewMeter()
                    
                    Spacer()
                    
                    // MARK: Bottom buttons
                    bottomButtons()
                }
                .padding(.horizontal, 30)
                .padding(.top, 20)
                
                // FOR THE BOTTOM-BUTTONS TRANSITION
                .animation(.easeOut, value: recorder.state)
                
            }
            
            // MARK: My sounds navigation
            .navigationDestination(isPresented: $navigatesToMySounds) {
                ToiletSoundListView()
            }
            
            .onAppear(perform: TelemetrySignal.addSoundAppear)
            .onDisappear(perform: TelemetrySignal.addSoundDisappear)
        }
        .onAppear {
            viewModel.context = context
        }
        .interactiveDismissDisabled(recorder.state != .notRecording)
    }
    
    
    private var recordIcon: String {
        if #available(iOS 18.0.0, *) {
            "microphone"
        } else {
            "record.circle.fill"
        }
    }
    

    @ViewBuilder private func time() -> some View {
        
        Group {
            if recorder.state == .notRecording {
                Text("00:00")
            } else {
                // Update every second
                TimelineView(PeriodicTimelineSchedule(from: Date(), by: 1)) { context in
                    Text(
                        Duration.seconds(recorder.recordingDuration)
                            .formatted(
                                Duration.TimeFormatStyle(
                                    pattern: .minuteSecond(padMinuteToLength: 2)
                                )
                            )
                    )
                    .contentTransition(.numericText())
                    .animation(.default, value: context.date)
                }
            }
        }
        .font(.emphasizedTitle72)
        .linearShadow(finalOffset: 6, color: .white)
        .foregroundStyle(AppColor.orange.level(500))
    }
    
    
    @ViewBuilder private func bottomButtons() -> some View {
        if recorder.state == .paused || recorder.state == .recording {
            HStack(alignment: .bottom, spacing: -20) {
                
                // MARK: Cancel button
                Button("Cancel recording", systemImage: "xmark", action: recorder.cancel)
                    .buttonStyle(RoundIconButtonStyle(style: .strokeOnly, size: .large, color: .orange))
                
                // MARK: Pause button
                Button("Pause recording", systemImage: "pause.fill", action: recorder.pause)
                    .buttonStyle(RoundIconButtonStyle(style: .strokeOnly, size: .extraLarge, color: .orange))
                .zIndex(2)
                .onGeometryChange(for: CGFloat.self, of: { $0.size.width }) { newValue in
                    pauseButtonWidth = newValue
                }
                .padding(.trailing, pauseButtonWidth / 2)
                .disabled(recorder.state == .paused)
            }
            
            // MARK: Transition in / out
            .transition(.offset(y: 50).combined(with: .opacity.animation(.easeOut)))
        }
    }
}

#Preview {
    @Previewable @State var vm = ToiletSoundViewModel()
    
    AddSoundView()
        .environment(vm)
}

#Preview("Sheet") {
    @Previewable @State var vm = ToiletSoundViewModel()
    
    Text("")
        .sheet(isPresented: .constant(true)) {
            AddSoundView()
                .environment(vm)
        }
}
