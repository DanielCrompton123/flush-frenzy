//
//  GameModeCard.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/27/25.
//

import SwiftUI
import LinearShadow

struct GameModeCard: View {
    let gameMode: GameMode
    @Binding var selection: GameMode?
    
    private let cornerRadius: CGFloat = 32
    
    var body: some View {
        
        ZStack(alignment: .top) {
            
            // MARK: Background
            // BACKGROUND
            Color.white
            
            // BACKGROUND WAVE
            Image(.cardWavedBackground)
                .resizable()
                .containerRelativeFrame(.vertical, { containerHeight, _ in
                    containerHeight * 0.35
                })
                .foregroundStyle(gameMode.color.level(50))
            
            content()
            
            // STROKE
            RoundedRectangle(cornerRadius: cornerRadius)
                .stroke(gameMode.color.level(500), lineWidth: 5)
                
        }
        .clipShape(.rect(cornerRadius: cornerRadius))
        .linearShadow(finalOffset: 8, color: gameMode.color.level(600))
        .frame(maxWidth: 400, maxHeight: 600)
        
    }
    
    
    @ViewBuilder private func content() -> some View {
        
        VStack(spacing: 0) {
            
            // MARK: Title
            Text(gameMode.name)
                .font(.title)
                .foregroundStyle(gameMode.color.level(600))
            
            Spacer()
            
            // MARK: Image+description
            VStack(spacing: 20) {
                Image(.classic)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .linearShadow(finalOffset: 4, color: gameMode.color.level(600))
//                    .frame(maxHeight: 200)
                
                Text(gameMode.description)
                    .font(.body)
                    .foregroundStyle(gameMode.color.level(500))
            }
            
            Spacer()
            
            // PLAY BUTTON
            Button("Play", systemImage: "arrow.right") {
                // Select the current game mode
                selection = gameMode
            }
            .buttonStyle(CardIconButtonStyle(size: .large, color: gameMode.color))
            
        }
        .multilineTextAlignment(.center)
        .padding(20)
        
    }
}

#Preview("Classic mode") {
    GameModeCard(gameMode: .classic, selection: .constant(nil))
        .frame(width: 300, height: 540)
        .padding()
}
