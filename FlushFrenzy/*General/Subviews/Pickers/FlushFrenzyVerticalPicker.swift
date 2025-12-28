//
//  FlushFrenzyPicker.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/29/25.
//

import SwiftUI
import LinearShadow

struct FlushFrenzyVerticalPicker<Content:View, C: RandomAccessCollection<S>, S: Identifiable>: View {
    
    @Binding var selection: S
    let items: C
    var color = AppColor.pink
    var size = SimpleStrokedIconButtonStyle.Size.medium
    @ViewBuilder let content: (S) -> Content
    
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            
            // ITEMS
            ForEach(items) { item in
                
                Button {
                    selection = item
                    dismiss()
                } label: {
                    Label {
                        content(item)
                    } icon: {
                        Image(systemName: item.id == selection.id ? "checkmark.circle.fill" : "circle")
                            .contentTransition(.symbolEffect(.replace))
                    }
                }
                .buttonStyle(SimpleStrokedIconButtonStyle(size: size, textShows: true))
            }
            
        }
        .padding(.vertical, 25)
        .padding(.horizontal, 20)
        .background {
            Image(.distortedRectangle1)
                .resizable()
                .foregroundStyle(.white)
                .linearShadow(finalOffset: 4, color: color.level(400))
        }
    }
    
}



fileprivate enum S: String, Identifiable, CaseIterable {
    case Seat, Cistern, Other
    var id: String { rawValue }
}
#Preview {
    @Previewable @State var sel = S.Seat
    
    FlushFrenzyVerticalPicker(selection: $sel, items: S.allCases) { s in
        Text(s.rawValue)
    }
    .padding()
}
