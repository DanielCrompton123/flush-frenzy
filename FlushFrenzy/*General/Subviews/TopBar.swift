//
//  TopBar.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/27/25.
//

import SwiftUI
import LinearShadow

struct TopBar: View {
    let title: String
    let leadingButtons: AnyView?
    let trailingButtons: AnyView?
    
    init(
        title: String,
        @ViewBuilder leadingButtons: () -> some View,
        @ViewBuilder trailingButtons: () -> some View
    ) {
        self.title = title
        self.leadingButtons = AnyView(leadingButtons())
        self.trailingButtons = AnyView(trailingButtons())
    }
    
    init(
        title: String,
        @ViewBuilder leadingButtons: () -> some View,
    ) {
        self.title = title
        self.leadingButtons = AnyView(leadingButtons())
        self.trailingButtons = nil
    }
    
    init(
        title: String,
        @ViewBuilder trailingButtons: () -> some View
    ) {
        self.title = title
        self.leadingButtons = nil
        self.trailingButtons = AnyView(trailingButtons())
    }
    
    init(title: String, closeButtonShows: Bool = true) {
        self.title = title
        self.leadingButtons = nil
        self.trailingButtons = closeButtonShows ? AnyView(CloseButton()) : nil
    }
    
    
    
    var body: some View {
        
        HStack(spacing: -25) {
            
            if let leadingButtons {
                HStack(spacing: -6) {
                    leadingButtons
                }
                .zIndex(1)
            }
            
            Text(title)
                .font(.title)
                .foregroundStyle(Color.Pink._500)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 20)
                .padding(.horizontal, 35)
                .background {
                    Image(.distortedCapsule1)
                        .resizable()
                        .foregroundStyle(.white)
                }
            
            if let trailingButtons {
                HStack(spacing: -6) {
                    trailingButtons
                }
                .zIndex(1)
            }
        }
    }
    
    
    struct CloseButton: View {
        @Environment(\.dismiss) private var dismiss
        var body: some View {
            Button("Close", systemImage: "xmark") {
                dismiss()
            }
            .buttonStyle(RoundIconButtonStyle(style: .shadowed, color: .red))
        }
    }
}

#Preview {
    ZStack {
        Color.gray
        TopBar(title: "Add a sound")
    }
}
#Preview {
    ZStack {
        Color.gray
        TopBar(title: "Title") {
            Button("Back", systemImage: "chevron.left") {
                
            }
            .buttonStyle(RoundIconButtonStyle(style: .shadowed, color: .blue))
        } trailingButtons: {
            Button("Forward", systemImage: "chevron.right") {
                
            }
            .buttonStyle(RoundIconButtonStyle(style: .shadowed, color: .green))
            
            Button("Delete", systemImage: "trash.fill") {
                
            }
            .buttonStyle(RoundIconButtonStyle(style: .shadowed, color: .red))
        }

    }
}
