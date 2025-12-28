//
//  SheetTemplate.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/27/25.
//

import SwiftUI

struct SheetTemplate<Content: View>: View {
    var topBar: TopBar
    var hasBackground = true
    @ViewBuilder let content: () -> Content
    
    
    //MARK: - Initializers
    init(
        title: String,
        closeButtonShows: Bool = true,
        hasBackground: Bool = true,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.hasBackground = hasBackground
        self.content = content
        self.topBar = TopBar(
            title: title,
            closeButtonShows: closeButtonShows
        )
    }
    
    init(
        title: String,
        hasBackground: Bool = true,
        @ViewBuilder leadingButtons: @escaping () -> some View,
        @ViewBuilder trailingButtons: @escaping () -> some View,
        @ViewBuilder content: @escaping () -> Content
    ) {
        
        self.topBar = TopBar(
            title: title,
            leadingButtons: leadingButtons,
            trailingButtons: trailingButtons
        )
        self.hasBackground = hasBackground
        self.content = content
    }
    
    init(
        title: String,
        hasBackground: Bool = true,
        @ViewBuilder leadingButtons: @escaping () -> some View,
        @ViewBuilder content: @escaping () -> Content
    ) {
        
        self.topBar = TopBar(
            title: title,
            leadingButtons: leadingButtons
        )
        self.hasBackground = hasBackground
        self.content = content
    }
    
    init(
        title: String,
        hasBackground: Bool = true,
        @ViewBuilder trailingButtons: @escaping () -> some View,
        @ViewBuilder content: @escaping () -> Content
    ) {
        
        self.topBar = TopBar(
            title: title,
            trailingButtons: trailingButtons
        )
        self.hasBackground = hasBackground
        self.content = content
    }
    
    
    
    //MARK: - View body
    
    var body: some View {
        
        ZStack {
            
            // MARK: Pink background / stroke
            RoundedRectangle(cornerRadius: 36)
                .fill(Color.Pink._100)
                .overlay {
                    RoundedRectangle(cornerRadius: 36)
                        .strokeBorder(Color.Pink._400, lineWidth: 8)
                }
                .ignoresSafeArea()
            
            
            VStack(spacing: hasBackground ? 30 : 0) {
                // MARK: TOP BAR
                topBar
                    .lineLimit(1)
                    .minimumScaleFactor(0.5)
                
                
                // MARK: CONTENT
                if hasBackground {
                    contentWithBG()
                } else {
                    contentWithScroll()
                }
                
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 30)
        }
        
        // PRESENTATION MODIFIERS
        .presentationBackground(Color.Pink._100)
        .presentationCornerRadius(36)
        .presentationBackgroundInteraction(.enabled)
        .interactiveDismissDisabled()
        
        // PINK BACKGROUND
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .availableToolbarVisibility(.hidden, for: .navigationBar)
    }
    
    
    @ViewBuilder private func contentWithBG() -> some View {
        // CONTENT AND BACKGROUNDS
        ZStack {
            // DARK BG
            RoundedRectangle(cornerRadius: 25)
                .fill(Color.Pink._600)
                .rotationEffect(.degrees(-2))
                .offset(x: -18, y: 15)
            
            // CONTENT WITH WHITE BG
            contentWithScroll()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(.white, in: .rect(cornerRadius: 25))
            
        }
        .padding(.horizontal, 25)
    }
    
    
    @ViewBuilder private func contentWithScroll() -> some View {
        ScrollView {
            content()
                .safeAreaPadding(.vertical, 30)
        }
        .contentMargins(20, for: .scrollContent)
        .scrollBounceBehavior(.basedOnSize)
        .scrollIndicators(.hidden)
    }
}

//MARK: - Previews

#Preview("Actual settings screen--sheet") {
    
    @Previewable @State var isp = true
    @Previewable @State var age = 10
    @Previewable @State var vibrations = false
    @Previewable @State var overlapping = false
    
    Button("Settings") {
        isp = true
    }
    .sheet(isPresented: $isp) {
        SheetTemplate(title: "Settings", closeButtonShows: true) {
            
            // SETTINGS SCREEN
            ScrollView {
                VStack(spacing: 30) {
                    
                    // AGE STEPPER
                    VStack(spacing: 10) {
                        Label("Change your age", systemImage: "figure.and.child.holdinghands")
                        
                        StepperInputField(value: $age)
                    }
                    
                    // VIBRATIONS
                    VStack(spacing: 10) {
                        Label("Vibrations", systemImage: "iphone.gen3.radiowaves.left.and.right")
                        
                        Button("Turn \(vibrations ? "off" : "on")", systemImage: vibrations ? "checkmark.circle.fill" : "xmark.circle.fill") {
                            vibrations.toggle()
                        }
                        .buttonStyle(HugeIconButtonStyle())
                    }
                    
                    
                    // OVERLAPPING SOUNDS
                    VStack(spacing: 10) {
                        Label("Overlapping sounds", systemImage: "hifispeaker.2.fill")
                        
                        Button("Turn \(overlapping ? "off" : "on")", systemImage: overlapping ? "checkmark.circle.fill" : "xmark.circle.fill") {
                            overlapping.toggle()
                        }
                        .buttonStyle(HugeIconButtonStyle())
                    }
                    
                    // BOTTOM BUTTONS
                    
                    Group {
                        Button("Read attributions", systemImage: "person.crop.rectangle.stack.fill") {
                            
                        }
                        
                        Button("Read privacy policy", systemImage: "shield.lefthalf.filled") {
                            
                        }
                        
                        Button("Suggest a feature", systemImage: "lightbulb.max.fill") {
                            
                        }
                        
                        Button("Restore all settings", systemImage: "xmark.bin.fill") {
                            
                        }
                        .tint(Color.Red._500)
                        .buttonStyle(SimpleStrokedIconButtonStyle(size: .small, textShows: true))
                    }
                    .buttonStyle(SimpleStrokedIconButtonStyle(size: .medium, textShows: true))
                    
                }
                .safeAreaPadding(.vertical, 30)
            }
            .contentMargins(20)
            
            
        }
    }
}


#Preview("Info sheet") {
    Text("")
        .sheet(isPresented: .constant(true)) {
            SheetTemplate(title: "Reset settings", closeButtonShows: true, hasBackground: false) {
                Text("Are you sure you want to reset all app settings? This includes **custom toilets & sounds**. This cannot be undone")
                    .foregroundStyle(Color.Red._600)
                    .multilineTextAlignment(.center)
                    .font(.body)
                    .fixedSize(horizontal: false, vertical: true)
                
                DeleteSlider(text: "Reset settings...", icon: "") {
                    
                }
            }
            .presentationDetents([.fraction(0.3)])
        }
    
}


#Preview("Sheet + navigation") {
    @Previewable @State var page2Shows = false
    
    Text("")
        .sheet(isPresented: .constant(true)) {
            
            NavigationStack {
                
                SheetTemplate(title: "Page 1") {
                    Button("go to page 2") {
                        page2Shows = true
                    }
                }
                
                .navigationDestination(isPresented: $page2Shows) {
                    SheetTemplate(title: "Page 1") {
                        Text("Page 2")
                    }
                }
            
                
                
            }
            
        }
}
