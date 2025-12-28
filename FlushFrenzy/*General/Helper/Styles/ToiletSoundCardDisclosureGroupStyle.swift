//
//  ExpandableCard.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 8/31/25.
//

import SwiftUI
import LinearShadow

struct ToiletSoundCardDisclosureGroupStyle: DisclosureGroupStyle {
    var color = AppColor.pink
    @State private var unexpandedHeight: CGFloat = 0
    @State private var expandedHeight: CGFloat = 0
    
    func makeBody(configuration: Configuration) -> some View {

        VStack(alignment: .leading, spacing: 20) {
            
            // MARK: Unexpanded
            configuration.label
                .onGeometryChange(for: CGFloat.self) {
                    $0.size.height
                } action: { newValue in
                    unexpandedHeight = newValue
                }
            
            // MARK: Expanded
            configuration.content
                .onGeometryChange(for: CGFloat.self) {
                    $0.size.height
                } action: { newValue in
                    expandedHeight = newValue
                }
        }
        .frame(maxWidth: .infinity)
        
        // When NOT expanded, limit the height of the disclosure group to the unexpanded height.
        // When expanded, allow it to go to the full height of the unexpanded and expanded, PLUS spacing in between (basically, don't limit the height)
        .frame(height: configuration.isExpanded ? nil : unexpandedHeight, alignment: .top)
        .padding(20)
        .clipShape(.rect(cornerRadius: 20))
        .background {
            RoundedRectangle(cornerRadius: 20)
                .fill(.white)
                .linearShadow(finalOffset: 6, color: AppColor.pink.level(300))
        }
        
        
        .onTapGesture {
            withAnimation(.easeOut) {
                configuration.isExpanded.toggle()
            }
        }

    }
}

// MARK: Preview
#Preview {
    @Previewable @State var isexp = false
    
    ZStack {
        AppColor.pink.level(100)
            .ignoresSafeArea()
        
        VStack {
            DisclosureGroup(isExpanded: $isexp) {
                // EXPANDED
                HStack {
                    ForEach(0..<20) {_ in
                        Capsule()
                            .fill(AppColor.pink.level(400))
                            .frame(width: 6, height: 30)
                    }
                }
                
                HStack(spacing: 20) {
                    
                    Button("Share", systemImage: "square.and.arrow.up") {
                        
                    }
                    .buttonStyle(RoundIconButtonStyle(style: .strokeOnly, color: .green))
                    
                    Button("More", systemImage: "ellipsis") {
                    }
                    .buttonStyle(RoundIconButtonStyle(style: .strokeOnly, color: .blue))
                    
                    Spacer()
                    
                    Text(Date(), format: .dateTime)
                        .font(.smallBody)
                        .foregroundStyle(AppColor.pink.level(300))
                }
                
            } label: {
                // UNEXPANDED
                HStack(spacing: 20) {
                    Button("Play", systemImage: "play.fill") {
                        
                    }
                    .buttonStyle(RoundIconButtonStyle(style: .shadowStroke))
                    
                    VStack(alignment: .leading, spacing: 10) {
                        HStack(alignment: .firstTextBaseline) {
                            
                            Text("Sound 1")
                                .font(.body)
                                .foregroundStyle(Color.Pink._600)
                            
                            Text("Sound 1")
                                .font(.smallBody)
                                .foregroundStyle(Color.Pink._500)
                        }
                        
                        Text(Date(), format: .dateTime)
                            .font(.smallBody)
                            .foregroundStyle(AppColor.pink.level(300))
                    }
                }
            }
            .disclosureGroupStyle(ToiletSoundCardDisclosureGroupStyle())
            .padding()
            .animation(.spring(), value: isexp)
            
            
            Spacer()
            
        }
    }
}
