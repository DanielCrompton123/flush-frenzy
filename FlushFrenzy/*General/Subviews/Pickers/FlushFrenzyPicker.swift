//
//  FlushFrenzyPicker.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/29/25.
//

import SwiftUI
import LinearShadow

struct FlushFrenzyPicker<Content:View, C: RandomAccessCollection<S>, S: Identifiable>: View {
    
    enum Style {
        case minor, major
        
        var itemFont: Font {
            switch self {
            case .minor:
                    .body
            case .major:
                    .headline
            }
        }
        
        var containerPadding: (CGFloat, CGFloat) {
            switch self {
            case .minor:
                (4, 4)
            case .major:
                (16, 8)
            }
        }
        
        var itemPadding: (CGFloat, CGFloat) {
            switch self {
            case .minor:
                (4, 4)
            case .major:
                (2, 6)
            }
        }
        
        var shape: AnyShape {
            switch self {
            case .minor:
                AnyShape(RoundedRectangle(cornerRadius: 25))
            case .major:
                AnyShape(Capsule())
            }
        }
    }
    
    @Binding var selection: S
    let items: C
    let style: Style
    var color = AppColor.pink
    @ViewBuilder let content: (S) -> Content
        
    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: 0) {
            
            // ITEMS
            ForEach(items) { item in
                
                Button {
                    withAnimation(.easeOut(duration: 0.4)) {
                        selection = item
                    }
                } label: {
                    content(item)
                        .foregroundStyle(color.level(600))
                        .frame(maxWidth: .infinity)
                        .font(style.itemFont)
                        .padding(.horizontal, style.itemPadding.0)
                        .padding(.vertical, style.itemPadding.1)
                        .background {
                            if selection.id == item.id {
                                itemBackground()
                                    .transition(.scale)
                            }
                        }
                }
                .buttonStyle(TapBounceButtonStyle())
            }
            
        }
        .padding(.horizontal, style.containerPadding.0)
        .padding(.vertical, style.containerPadding.1)
        .background(color.level(50), in: style.shape)
        .linearShadow(finalOffset: 4, color: color.level(400))
    }
    
    
    @ViewBuilder private func itemBackground() -> some View {
        style.shape
            .fill(.white)
            .linearShadow(finalOffset: style == .major ? 4 : 0, color: color.level(600))
    }
}



fileprivate enum S: String, Identifiable, CaseIterable {
    case Seat, Cistern, Other
    var id: String { rawValue }
}
#Preview {
    @Previewable @State var sel = S.Seat
    
    VStack {
        FlushFrenzyPicker(selection: $sel, items: S.allCases, style: .major) { s in
            Text(s.rawValue)
        }
        FlushFrenzyPicker(selection: $sel, items: S.allCases, style: .minor) { s in
            Text(s.rawValue)
        }
        FlushFrenzyPicker(selection: $sel, items: S.allCases, style: .major) { s in
            Text(s.rawValue)
        }
        FlushFrenzyPicker(selection: $sel, items: S.allCases, style: .minor) { s in
            Text(s.rawValue)
        }
    }
    .padding()
}
