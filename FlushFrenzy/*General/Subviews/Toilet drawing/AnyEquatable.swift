//
//  AnyEquatable.swift
//  FlushFrenzy
//
//  Created by Assistant on 9/29/25.
//

import Foundation

/// A type-erased wrapper for any value that conforms to `Equatable`.
///
/// Use `AnyEquatable` when you need to store heterogeneous `Equatable` values
/// (e.g., in an array) and compare them for equality in a type-erased way.
///
/// Two `AnyEquatable` values are equal if and only if their underlying concrete
/// types are the same and those values compare equal using that type's `==`.
struct AnyEquatable: Equatable {
    private let _isEqual: (Any) -> Bool
    private let _value: Any

    /// Wrap a concrete `Equatable` value.
    init<T: Equatable>(_ value: T) {
        self._value = value
        self._isEqual = { other in
            guard let other = other as? T else { return false }
            return other == value
        }
    }

    static func == (lhs: AnyEquatable, rhs: AnyEquatable) -> Bool {
        lhs._isEqual(rhs._value)
    }
}

extension AnyEquatable: CustomStringConvertible {
    var description: String { String(describing: _value) }
}

/// Convenience helpers for optionals
extension Optional where Wrapped: Equatable {
    /// Type-erases an optional `Equatable` into an optional `AnyEquatable`.
    /// Returns `nil` when `self` is `nil`.
    func erased() -> AnyEquatable? {
        switch self {
        case .some(let value): return AnyEquatable(value)
        case .none: return nil
        }
    }
}
