//
//  CustomizeToiletView.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/30/25.
//

import SwiftUI
import SwiftData
import LinearShadow

struct CustomizeToiletView: View {
    
    let toilet: CustomToilet
    
    
    @Query private var toilets: [CustomToilet]
    
    @Environment(CustomToiletViewModel.self) private var customToiletVM
    @Environment(\.modelContext) private var context
    
    var body: some View {
        @Bindable var customToiletVM = customToiletVM
        
        NavigationStack {
            
            // MARK: Sheet template and toolbar buttons
            CustomizeToiletViewSheetTemplate(toilets: toilets) {
                
                VStack {
                    if customToiletVM.congratsIsPresented {
                        // MARK: Congrats presentation
                        CustomizeToiletCongratsView(toilet: toilet)
                            .transition(.move(edge: .trailing))
                    } else {
                            
                        VStack(spacing: 10) {
                            
                            // MARK: Clear selection and duplicate
                            topButtonRow()
                            
                            // MARK: Toilet preview
                            ToiletView(toilet: toilet)
                                .frame(height: 250)
                                .id(String(describing: toilet.cisternFill) + String(describing: toilet.seatFill))
                            
                            // MARK: Toilet editor
                            CustomizeToiletViewToiletEditor(toilet: toilet)
                        }
                                                
                        .transition(.move(edge: .leading))
                        
                    }
                    
                }
                
                // MARK: Transition
                .frame(maxHeight: .infinity)
                .animation(.interactiveSpring, value: customToiletVM.congratsIsPresented)
                
            }
            .onAppear(perform: TelemetrySignal.custoomizeLooAppear)
            .onDisappear(perform: TelemetrySignal.custoomizeLooDisappear)

        }
    }
    
    
    @ViewBuilder private func topButtonRow() -> some View {
        HStack {
            Button("Copy", systemImage: "square.filled.on.square", action: customToiletVM.duplicate)
            .buttonStyle(LinkButtonStyle(color: .blue))
            
            Spacer()
            
            Button(
                "Deselect",
                systemImage: "arrow.counterclockwise",
                action: customToiletVM.deselect
            )
            .buttonStyle(LinkButtonStyle(color: .red))
            
        }
    }
    
}




//MARK: - Previews

#Preview("Testing toilets") {
    
    @Previewable @State var t = CustomToilet(
        seatFill: .init(color: CodableColor(
            from: .red,
            in: .init())
        ),
        cisternFill: .init(color: CodableColor(
            from: .red,
            in: .init())
        ))
    
    Text("")
        .sheet(isPresented: .constant(true)) {
            SheetTemplate(title: "New toilet", closeButtonShows: true, hasBackground: false) {
                CustomizeToiletView(toilet: t)
                    .modelContainer(try! PreviewStorage(for: CustomToilet.self, data: \.testingDefaults).cnt)
            }
        }
        .environment(CustomToiletViewModel())
        .environment(ToiletSoundViewModel())
}


#Preview("No toilets") {
    
    @Previewable @State var t = CustomToilet(
        seatFill: .init(color: CodableColor(
            from: .red,
            in: .init())
        ),
        cisternFill: .init(color: CodableColor(
            from: .red,
            in: .init())
        ))
    
    Text("")
        .sheet(isPresented: .constant(true)) {
            SheetTemplate(title: "New toilet", closeButtonShows: true, hasBackground: false) {
                CustomizeToiletView(toilet: t)
                    .modelContainer(try! PreviewStorage(for: CustomToilet.self).cnt)
            }
        }
}
