//
//  FillEditor.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 7/1/25.
//

import SwiftUI

struct FillTypePicker: View {
    let fill: Fill
    
    @State private var fillTypePopupShows = false
    
    var body: some View {
        @Bindable var fill = fill
        
        // MARK: Picker button
        Button(fill.fillType.name, systemImage: "chevron.up.chevron.down") {
            // When the button is pressed, show the popup to pick fill types
            fillTypePopupShows = true
        }
        .labelStyle(DistortedHighlightedLabelStyle(iconShows: true))
        .buttonStyle(TapBounceButtonStyle())
        
        // MARK: Popover
        .popover(isPresented: $fillTypePopupShows, arrowEdge: .top) {
            
            ScrollView {
                FlushFrenzyVerticalPicker(
                    selection: $fill.fillType,
                    items: Fill.FillType.allCases
                ) { fillType in
                    Text(fillType.name)
                }
                .flushFrenzyPopover()
                .onChange(of: fill.fillType) { oldValue, newValue in
                    // Whenever the fill type changes, update the fill's value to reflect it
                    fill.updateValues()
                }
            }
            
        }
    }
}

#Preview {
    @Previewable @State var f = Fill(color: .init(from: .pink))
    
    Text("")
        .sheet(isPresented: .constant(true)) {
            SheetTemplate(title: "Fill type picker", closeButtonShows: false) {
                FillTypePicker(fill: f)
            }
        }
}

