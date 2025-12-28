//
//  ToiletSoundListView.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 8/28/25.
//

import SwiftUI
import SwiftData
import LinearShadow

struct ToiletSoundListView: View {
    
    @Query private var toiletSounds: [ToiletSound]
    
    private var sortedToiletSounds: [ToiletSound] {
        toiletSounds.sorted { a, b in
            a.creationDate > b.creationDate
        }
    }
    
    @Environment(\.dismiss) private var dismiss
    @Environment(ToiletSoundViewModel.self) private var viewModel
    
    var body: some View {
        SheetTemplate(title: "My sounds", hasBackground: false, leadingButtons: {
            Button("Back", systemImage: "chevron.left") {
                dismiss()
            }
            .buttonStyle(RoundIconButtonStyle(style: .shadowed, color: .blue))
            
        }) {
            
            if sortedToiletSounds.isEmpty {
                
                // MARK: No toilets
                VStack {
                    Image(systemName: "speaker.trianglebadge.exclamationmark")
                        .font(.system(size: 120, weight: .black))
                    Text("Record a toilet sound to see it here!")
                        .font(.emphasizedBody)
                    
                }
                .foregroundStyle(AppColor.pink.level(400))
                .multilineTextAlignment(.center)
                
            } else {
                
                // MARK: Content
                LazyVStack(spacing: 20) {
                    
                    ForEach(sortedToiletSounds) { sound in
                        // MARK: List item
                        ToiletSoundListItem(sound: sound)
                    }
                    
                }
                
            }

        }
    }
}


//MARK: - Previews

#Preview {
    @Previewable @State var vm = ToiletSoundViewModel()
    let store = try! PreviewStorage(for: ToiletSound.self, data: \.testingDefaults)
    
    Text("")
        .sheet(isPresented: .constant(true)) {
            ToiletSoundListView()
                .environment(vm)
        }
        .modelContainer(store.cnt)
}


#Preview("No toilets") {
    @Previewable @State var vm = ToiletSoundViewModel()
    let store = try! PreviewStorage(for: ToiletSound.self)
    
    Text("")
        .sheet(isPresented: .constant(true)) {
            ToiletSoundListView()
                .environment(vm)
        }
        .modelContainer(store.cnt)
}
