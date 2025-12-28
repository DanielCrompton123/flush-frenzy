//
//  ToiletButton.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/29/25.
//

import SwiftUI

struct ToiletButton: View {
    
    enum Style {
        case simplified, classic
    }
    
    @ViewBuilder var content: () -> AnyView
    let category: ToiletSoundCategory
    var style = Style.classic
    var color = AppColor.pink
    
    init(category: ToiletSoundCategory, style: Style = .classic, color: AppColor = .pink) {
        self.category = category
        self.content = {
            AnyView(
                category.image
                    .resizable()
                    .aspectRatio(contentMode: .fit)
            )
        }
        self.style = style
        self.color = color
    }
    
    init(toilet: CustomToilet? = nil, style: Style = .classic, color: AppColor = .pink) {
        self.category = .toilet
        self.content = { AnyView(
            ToiletView(toilet: toilet)
        ) }
        self.style = style
        self.color = color
    }
    
    @Environment(SoundPlayerHelper.self) private var soundPlayerHelper
    
    var body: some View {
        Button {
            // Play sound
            do {
                try soundPlayerHelper.play(category: category)
            } catch {
                print("[ToiletButton play sound button]: Error playing \(category.rawValue) sound: \(error)")
            }
        } label: {
            content()
        }
        .buttonStyle(ToiletButtonStyle(isPlain: style == .simplified))
    }
    
}

#Preview {
    VStack {
        ToiletButton(category: .toilet)
        ToiletButton(category: .burp)
        ToiletButton(category: .brush)
        ToiletButton(category: .paper)
        ToiletButton(category: .plunger)
    }
    .environment(SoundPlayerHelper())
}

#Preview {
    VStack {
        ToiletButton(toilet: CustomToilet(seatFill: .init(color: Fill.defaultFill), cisternFill: .init(color: Fill.defaultFill)))
        
        ToiletButton(category: .burp)
        
        HStack {
            ToiletButton(category: .brush)
            ToiletButton(category: .plunger)
        }
    }
    .environment(SoundPlayerHelper())
}
