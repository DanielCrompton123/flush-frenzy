//
//  ModelContainerState.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 10/4/25.
//

import Foundation
import SwiftData


@MainActor
class ModelContainerState {
        
    private let container: ModelContainer
    
    var context: ModelContext { container.mainContext }
    
    static var shared: ModelContainerState!
    
    init(container: ModelContainer) {
        self.container = container
    }
    
    static func initialize(with container: ModelContainer) {
        shared = .init(container: container)
    }
}
