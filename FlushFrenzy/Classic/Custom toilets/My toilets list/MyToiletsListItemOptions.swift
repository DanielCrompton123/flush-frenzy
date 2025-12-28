//
//  MyToiletsListItemOptions.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 8/9/25.
//

import SwiftUI
import SwiftData

struct MyToiletsListItemOptions: View {
    @Environment(CustomToiletViewModel.self) private var classicVM
    let toilet: CustomToilet
    
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        @Bindable var toilet = toilet
        
            
        VStack(spacing: 20) {
            
            // MARK: Name field
            VStack(spacing: 6) {
                Label("Change name...", systemImage: "signature")
                    .labelStyle(FlushFrenzyLabelStyle(level: .regular))
                
                TextField("No name", text: $toilet.name)
                    .textFieldStyle(FlushFrenzyTextFieldStyle(size: .regular))
                    .onSubmit {
                        toilet.name = toilet.name.trimmingCharacters(in: .whitespacesAndNewlines)
                    }
            }
            
            // MARK: Share button
            ShareLink(
                item: toilet.transferable,
                subject: nil,
                message: nil,
                preview: SharePreview(toilet.name)
            ) {
                Label("Share", systemImage: "square.and.arrow.up.fill")
            }
            .buttonStyle(PlainFilledButtonStyle(size: .medium))
            
            
            // MARK: Delete slider
            DeleteSlider {
                classicVM.delete(toilet)
            }
            
        }
        .multilineTextAlignment(.center)
    }
}

#Preview {
    MyToiletsListItem(toilet: .testingDefaults[0])
}
