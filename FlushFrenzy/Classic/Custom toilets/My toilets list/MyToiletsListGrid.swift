//
//  MyToilersListGrid.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 8/9/25.
//

import SwiftUI
import SwiftData



@MainActor
struct MyToiletsListGrid: View {
    @Query private var toilets: [CustomToilet]
    
    private var sortedToilets: [CustomToilet] {
        toilets.sorted { a, b in
            a.creationDate > b.creationDate
        }
    }
    
    var body: some View {
        
        // MARK: Toilet grid
        ScrollView {
            LazyVGrid(columns: [.init(.adaptive(minimum: 150, maximum: 200), spacing: 20)], spacing: 20) {
                
                ForEach(sortedToilets) { toilet in
                    MyToiletsListItem(toilet: toilet)
                }
                
            }
        }
        
    }
}



#Preview("Testing defaults") {
    MyToiletsListGrid()
        .modelContainer(try! PreviewStorage(for: CustomToilet.self, data: \.testingDefaults).cnt)
}


#Preview("No toilets") {
    MyToiletsListGrid()
        .modelContainer(try! PreviewStorage(for: CustomToilet.self).cnt)
}
