//
//  MyToiletsListItem.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 8/9/25.
//

import SwiftUI
import LinearShadow

struct MyToiletsListItem: View {
    let toilet: CustomToilet
        
    @Environment(CustomToiletViewModel.self) private var classicVM
    
    var body: some View {
        @Bindable var classicVM = classicVM
        
        
        VStack(spacing: -16) {
            
            Button {
                classicVM.select(toilet)
            } label: {

                VStack(spacing: 10) {
                    
                    let str = toilet.name.isEmpty ? toilet.creationDate.formatted(date: .numeric, time: .omitted) : toilet.name
                    Text(str)
                        .font(.body)
                        .foregroundStyle(AppColor.pink.level(600))
                        .lineLimit(2)
                    
                    ToiletView(toilet: toilet)
                        .padding(.bottom, 10)
                    
                }
                .frame(maxWidth: .infinity)
                .padding(20)
                
                // MARK: Container background
                .background {
                    RoundedRectangle(cornerRadius: 25)
                        .fill(.white)
                        .overlay {
                            RoundedRectangle(cornerRadius: 25)
                                .stroke(AppColor.pink.level(50), lineWidth: 2)
                        }
                }
                .linearShadow(finalOffset: 4, color: AppColor.pink.level(600))
                
            }
            .buttonStyle(TapBounceButtonStyle())
            
            // MARK: Ellipsis button
            Button("Options", systemImage: "ellipsis") {
                classicVM.myToiletsListItemOptions = toilet
            }
            .buttonStyle(CardIconButtonStyle(size: .small, color: .pink, isSimplified: false))
            
        }
        .frame(height: 250)
        
        // MARK: Options sheet
        .sheet(item: $classicVM.myToiletsListItemOptions) { toilet in
            SheetTemplate(title: "Options", hasBackground: false) {
                MyToiletsListItemOptions(toilet: toilet)
            }
            .presentationDetents([.fraction(0.65)])
        }
    }
}

#Preview {
    MyToiletsListItem(toilet: .testingDefaults[0])
        .padding()
        .frame(width: 213)
}
