//
//  CustomizeToiletViewToiletEditor.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 9/26/25.
//

import SwiftUI

struct CustomizeToiletViewToiletEditor: View {
    let toilet: CustomToilet
    
    @State private var editingArea = CustomToilet.EditingArea.cistern
    @State private var fillTypePopupShows = false

    var body: some View {
        VStack(spacing: 30) {
            
            VStack(spacing: 10) {
                // Which part label
                Label("Which part?", systemImage: "square.on.square.squareshape.controlhandles")
                    .labelStyle(FlushFrenzyLabelStyle(level: .heading))
                
                // Part picker
                FlushFrenzyPicker(
                    selection: $editingArea,
                    items: CustomToilet.EditingArea.allCases,
                    style: .minor
                ) { editingStyle in
                    Text(editingStyle.id)
                }
                .onChange(of: editingArea) { oldValue, newValue in
                    print("[CustomizeToiletViewToiletEditor]: Editing area changed to \(newValue)")
                }
            }
            
            Group {
                if editingArea == .cistern {
                    FillEditor(fill: toilet.cisternFill)
                        .onChange(of: toilet.cisternFill.fillColor) { oldValue, newValue in
                            print("[CustomizeToiletViewToiletEditor]: Cistern fill color changed")
                        }
                } else {
                    FillEditor(fill: toilet.seatFill)
                        .onChange(of: toilet.seatFill.fillColor) { oldValue, newValue in
                            print("[CustomizeToiletViewToiletEditor]: Seat fill color changed")
                        }
                }
            }
            .id(editingArea)

        }
        .padding(.horizontal, 20)
        .padding(.vertical, 30)
        
        // WHITE BG
        .background(.white, in: .rect(cornerRadius: 25))
    }
}
