//
//  HomeView.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/27/25.
//

import SwiftUI
import SwiftData

struct HomeView: View {
    
    @State private var settingsShows = false
    @State private var selectedGameMode: GameMode?
    @Environment(\.modelContext) private var ctx
    @Environment(CustomToiletViewModel.self) private var customToiletVM
    
    var body: some View {
        
        NavigationStack {
            ZStack {
                
                // BACKGROUND COLOR
                AppColor.pink.topToBottom(50, 200)
                    .ignoresSafeArea()
                
                
                // MAIN CONTENT
                
                VStack {
                    Spacer(minLength: 0)
                    // ILLUSTRATION
                    Image(.illustration)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .containerRelativeFrame(.horizontal, { length, axis in
                            length * (3.0/5.0)
                        })
                        .effectStroke(.white, width: 2)
                        .frame(maxWidth: .infinity)
                        .overlay(alignment: .topLeading) {
                            
                            // SETTINGS BUTTON
                            Button("Settings", systemImage: "gear") {
                                settingsShows = true
                            }
                            .buttonStyle(SimpleStrokedIconButtonStyle(size: .medium))
                            
                        }
                    
                    Spacer(minLength: 40)
                    
                    // CLASSIC MODE CARD
                    GameModeCard(gameMode: .classic, selection: $selectedGameMode)
                    
                    Spacer(minLength: 0)
                }
                .padding(.horizontal, 40)
                .padding(.vertical, 30)
                
            }
            .onAppear {
                customToiletVM.context = ctx
            }
            
            // MARK: SETTINGS
            .sheet(isPresented: $settingsShows) {
                
                // DISPLAY IN A SHEET WRAPPER
                SheetTemplate(title: "Settings", closeButtonShows: true) {
                    SettingsView()
                }
            }
            
            // MARK: NAVIGATE TO GAME MODE
            .navigationDestination(item: $selectedGameMode) { gameMode in
                switch gameMode {
                case .classic:
                    ClassicView()
                default:
                    Text("[HomeView]: \(gameMode.name) has not been handled yet")
                }
            }
            
            .onAppear {
                ModelContainerState.initialize(with: ctx.container)
            }
            
        }
    }
}

#Preview {
    @Previewable @State var ad = AppDefaults()
    HomeView()
        .environment(ad)
}
