//
//  EditToiletSoundView.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 9/5/25.
//

import SwiftUI
import LinearShadow

struct EditToiletSoundView: View {
    @Environment(ToiletSoundViewModel.self) private var viewModel
    
    
    let sound: ToiletSound
    
    var body: some View {
        @Bindable var sound = sound
        
        SheetTemplate(title: "Options", closeButtonShows: true, hasBackground: false) {
            VStack(spacing: 30) {
                
                // MARK: Rename
                item(title: "Rename toilet sound", icon: "rectangle.and.pencil.and.ellipsis") {
                    TextField("No name", text: $sound.name)
                        .textFieldStyle(FlushFrenzyTextFieldStyle(size: .regular))
                        .multilineTextAlignment(.center)
                        .onSubmit {
                            sound.name = sound.name.trimmingCharacters(in: .whitespacesAndNewlines)
                        }
                }
                
                // MARK: Category picker
                item(title: "Sound category", icon: "circle.hexagongrid") {
                    ScrollView(.horizontal) {
                        HStack(spacing: 20) {
                            ForEach(ToiletSoundCategory.allCases, id: \.rawValue) { category in
                                Button {
                                    // Select this category
                                    sound.category = category
                                } label: {
                                    category.image
                                        .resizable()
                                        .aspectRatio(contentMode: .fit)
                                        .frame(height: 100)
                                        .padding(10)
                                        .background {
                                            ZStack {
                                                // IF SELECTED, ADD THE BACKGROUND
                                                if category == sound.category {
                                                    RoundedRectangle(cornerRadius: 20)
                                                        .fill(.white)
                                                        .linearShadow(finalOffset: 4, color: AppColor.pink.level(400))
                                                        .transition(.scale(scale: 0))
                                                }
                                            }
                                            .animation(.easeOut, value: sound.category)
                                        }
                                        .padding(.bottom, 4) // because of the drop shadow
                                }
                                .buttonStyle(TapBounceButtonStyle())
                            }
                        }
                        .safeAreaPadding(.horizontal, 30) // Add the padding back again
                    }
                    .scrollIndicators(.hidden)
                    .padding(-30) // Remove the padding added earlier
                    .background(AppColor.pink.level(200), in: .rect(cornerRadius: 20))
                }
                
                // MARK: Delete
                DeleteSlider {
                    viewModel.delete()
                }
            }
        }
    }
    
    @ViewBuilder private func item<C: View>(title: String, icon: String, @ViewBuilder content: @escaping () -> C) -> some View {
        
        VStack(spacing: 10) {
            Label(title, systemImage: icon)
                .labelStyle(FlushFrenzyLabelStyle(level: .regular))
            content()
        }
        
    }
}

#Preview {
    @Previewable @State var vm = ToiletSoundViewModel()
    
    ZStack {
        AppColor.pink.level(100)
            .ignoresSafeArea()
        
        
        ToiletSoundListItem(sound: ToiletSound.testingDefaults[0])
            .padding(20)
            .frame(height: 300)
    }
    .environment(vm)
}
