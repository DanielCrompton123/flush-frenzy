//
//  Toilet model container.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 8/9/25.
//

import SwiftUI
import SwiftData


@MainActor
class PreviewStorage {
    let cnt: ModelContainer
    let context: ModelContext
    
    init<M: PersistentModel, S: Sequence<M>>(for type: M.Type, data: KeyPath<M.Type, S>) throws {
        
        cnt = try ModelContainer(for: type, configurations: ModelConfiguration(isStoredInMemoryOnly: true))
                
        context = cnt.mainContext
        
        for defDat in M.self[keyPath: data] {
            context.insert(defDat)
        }
    }
    
    
    init<M: PersistentModel>(for type: M.Type) throws {
        
        cnt = try ModelContainer(for: type, configurations: ModelConfiguration(isStoredInMemoryOnly: true))
                
        context = cnt.mainContext
    }
    
}
