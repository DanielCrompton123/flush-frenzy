//
//  FillColorEditor.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 7/1/25.
//

import SwiftUI

struct FillGradientEditor: View {
    @Binding var colors: [CodableColor]
    
    static let maxColors = 6
    
    var body: some View {
        HStack {
            
            // MARK: COLOR PICKERS
            ScrollView(.horizontal) {
                HStack(spacing: -10) {
                    
                    ForEach(Array(colors.enumerated()), id: \.offset) { index, color in
                        
                        FlushFrenzyColorPicker(
                            selection: Binding {
                                colors[index]
                            } set: {
                                colors[index] = $0
                            }
                        )
                        .transition(.scale)
                        
                    }
                    
                }
            }
            .scrollIndicators(.hidden)
            
            // MARK: + / - BUTTONS
            
            HStack(spacing: -10) {
                Button("Add color", systemImage: "plus") {
                    withAnimation(.easeOut) {
                        colors.append(.init(from: .brown))
                    }
                }
                .disabled(colors.count >= Self.maxColors)
                
                Button("Remove last color", systemImage: "minus") {
                    withAnimation(.easeOut) {
                        _ = colors.popLast()
                    }
                }
                .disabled(colors.count <= 2)

            }
            .buttonStyle(RoundIconButtonStyle(style: .stroked))
            
        }
    }
}

#Preview {
    @Previewable @State var fill = Fill(gradient: [.init(from: .blue), .init(from: .yellow)])
    
    Text("")
        .sheet(isPresented: .constant(true)) {
            SheetTemplate(title: "", closeButtonShows: false) {
                FillEditor(fill: fill)
            }
        }
}

