//
//  CustomizeToiletCongratsView.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 9/26/25.
//

import SwiftUI

struct CustomizeToiletCongratsView: View {
    let toilet: CustomToilet
    @Environment(CustomToiletViewModel.self) private var classicVM
    
    var body: some View {
        @Bindable var toilet = toilet
        
        VStack(spacing: -10) {
            
            // MARK: Toilet preview
            ZStack(alignment: .bottom) {
                Ellipse()
                    .fill(.white)
                    .frame(width: 150, height: 75)
                    .blur(radius: 15)
                
                ToiletView(toilet: toilet)
                    .frame(height: 200)
                    .shimmer(color: AppColor.pink.level(50), height: 120, speedFactor: 0.1)
            }
            
                            
            // MARK: Well done banner
            Text("Awesome f-artwork!")
                .font(.emphasizedBody)
                .foregroundStyle(AppColor.pink.level(600))
                .frame(maxWidth: .infinity)
                .padding(.vertical, 15)
                .background {
                    Image(.distortedRectangle3)
                        .resizable()
                        .foregroundStyle(.white)
                }
                .zIndex(2)
                            
            VStack(spacing: 20) {
                
                // MARK: Name
                item(name: "Give it a name", icon: "rectangle.and.pencil.and.ellipsis") {
                    TextField("No Name", text: $toilet.name)
                        .multilineTextAlignment(.center)
                        .textFieldStyle(FlushFrenzyTextFieldStyle(size: .regular))
                        .onSubmit {
                            toilet.name = toilet.name.trimmingCharacters(in: .whitespacesAndNewlines)
                        }
                }
                
                // MARK: Share
                item(name: "Sharing is caring...", icon: "person.2.fill") {
                    ShareLink(
                        item: toilet.transferable,
                        subject: nil,
                        message: nil,
                        preview: SharePreview(toilet.name)
                    ) {
                        Label("Share", systemImage: "square.and.arrow.up.fill")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(PlainFilledButtonStyle(size: .medium))
                    
                    Button(action: classicVM.saveToPhotos) {
                        Label("Save to Photos", systemImage: "square.and.arrow.down.fill")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(PlainFilledButtonStyle(size: .small))
                }
                
                // MARK: Delete
                item(name: "If you don't like it...", icon: "trash") {
                    DeleteSlider(text: "Delete toilet", delete: classicVM.delete)
                }
            }
            .padding()
            .padding(.top, 5)
            .background(AppColor.pink.level(600), in: .rect(cornerRadius: 20))
            .padding(.horizontal, 20) // 10 on each side
        }
    }
    
    
    @ViewBuilder private func item<V: View>(
        name: String,
        icon: String,
        @ViewBuilder view: () -> V
    ) -> some View {
        VStack {
            Label(name, systemImage: icon)
                .labelStyle(FlushFrenzyLabelStyle(level: .regular, color: nil))
                .foregroundStyle(.white)
            
            view()
        }
    }
}


//MARK: - Preview

#Preview {
    Text("")
        .sheet(isPresented: .constant(true)) {
            SheetTemplate(title: "New toilet", closeButtonShows: false, hasBackground: false) {
                CustomizeToiletCongratsView(toilet: CustomToilet())
            }
        }
}
