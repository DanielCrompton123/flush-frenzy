//
//  CustomizeToiletViewSheetTemplate.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 9/26/25.
//

import SwiftUI

struct CustomizeToiletViewSheetTemplate<Content: View>: View {
    
    let toilets: [CustomToilet]
    @ViewBuilder let content: () -> Content
    
    @Environment(CustomToiletViewModel.self) private var customToiletVM
    @State private var cancelConfDlgShows = false

    
    var body: some View {
        @Bindable var customToiletVM = customToiletVM
        
        
        SheetTemplate(title: customToiletVM.congratsIsPresented ? "Well done!" : "Customize", hasBackground: false) {
            // Leading buttons
            // MARK: Discard, toilet list buttons
            
            Group {
                if customToiletVM.congratsIsPresented {
                    Button("Back to edit", systemImage: "arrowshape.backward") {
                        customToiletVM.congratsIsPresented = false
                    }
                    .buttonStyle(RoundIconButtonStyle(style: .shadowed, color: .blue))
                    .transition(.scale(scale: 0))
                } else {
                    Button("Discard toilet", systemImage: "xmark") {
                        cancelConfDlgShows = true
                    }
                    .buttonStyle(RoundIconButtonStyle(style: .shadowed, color: .red))
                    .transition(.scale(scale: 0))
                    .confirmationDialog(
                        "This toilet will not be saved...",
                        isPresented: $cancelConfDlgShows,
                        titleVisibility: .visible
                    ) {
                        Button("OK", role: .destructive, action: customToiletVM.discard)
                        
                        if #available(iOS 26.0, *) {
                            Button("Save", role: .confirm, action: customToiletVM.save)
                        } else {
                            Button("Save", role: .cancel, action: customToiletVM.save)
                        }
                    }
                }
            }
            .animation(.easeOut, value: customToiletVM.congratsIsPresented)
            
            Button("My toilet list", systemImage: "checklist.unchecked") {
                customToiletVM.myToiletsShows = true
            }
            .buttonStyle(RoundIconButtonStyle(style: .shadowed, color: .purple))
            .disabled(toilets.isEmpty)
            
        } trailingButtons: {
            // MARK: Done button
            Button(
                "Done",
                systemImage: "checkmark",
                action: customToiletVM.save
            )
            .buttonStyle(RoundIconButtonStyle(style: .shadowed, color: .green))
            
        } content: {
            content()
        }
        
        // MARK: My toilets navigation
        .navigationDestination(isPresented: $customToiletVM.myToiletsShows) {
            SheetTemplate(title: "My toilets", hasBackground: false, leadingButtons: {
                Button("Back to edit toilet", systemImage: "arrow.backward") {
                    customToiletVM.myToiletsShows = false
                }
                .buttonStyle(RoundIconButtonStyle(style: .shadowed, color: .blue))
            }) {
                MyToiletsListGrid()
            }
        }
    }
}
