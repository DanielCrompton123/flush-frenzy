//
//  ResetAllSettingsView.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/28/25.
//

import SwiftUI

struct ResetAllSettingsView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(AppDefaults.self) private var appDefaults
    
    var body: some View {
        VStack(spacing: 30) {
            
            Text("Are you sure you want to reset all app settings? This includes **custom toilets & sounds** and cannot be undone...")
                .foregroundStyle(Color.Red._600)
                .multilineTextAlignment(.center)
                .font(.body)
                .fixedSize(horizontal: false, vertical: true)
            
            DeleteSlider(text: "Reset settings...", icon: "trash") {
                appDefaults.reset()
                dismiss()
            }
            
        }
    }
}

#Preview {
    @Previewable @State var h = CGFloat.zero
    
    
    Text("")
        .sheet(isPresented: .constant(true)) {
            SheetTemplate(title: "Reset settings", closeButtonShows: true, hasBackground: false) {
                ResetAllSettingsView()
            }
            .onGeometryChange(for: CGFloat.self) { proxy in
                proxy.size.height
            } action: { height in
                h = height
            }
            .presentationDetents([.height(h)])
        }

}
