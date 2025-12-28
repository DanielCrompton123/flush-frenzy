//
//  Binding+ext.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 8/3/25.
//

import SwiftUI


extension Binding {
    func unwrapWrappedValue<T: Sendable>() -> Binding<T>? where Value == Optional<T> {
        guard let wrappedValue else { return nil }
        
        return Binding<T> {
            wrappedValue
        } set: { new in
            self.wrappedValue = new
        }

    }
}
