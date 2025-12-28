//
//  AppDefaults.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/28/25.
//

import Foundation

@Observable
@MainActor
class AppDefaults {
    
    var age: Int {
        didSet {
            UserDefaults.standard.set(age, forKey: "age")
        }
    }
    
    var overlappingSounds: Bool {
        didSet {
            UserDefaults.standard.set(overlappingSounds, forKey: "overlappingSounds")
        }
    }
    
    var vibrations: Bool {
        didSet {
            UserDefaults.standard.set(vibrations, forKey: "vibrations")
        }
    }
    
    
    
    init() {
        // First set the default values used when there's no data
        UserDefaults.standard.register(defaults: [
            "age": 5,
            "overlappingSounds": false,
            "vibrations": true
        ])
        
        // Read the data in user defaults
        age = UserDefaults.standard.integer(forKey: "age")
        overlappingSounds = UserDefaults.standard.bool(forKey: "overlappingSounds")
        vibrations = UserDefaults.standard.bool(forKey: "vibrations")
    }
    
    init(age: Int, overlappingSounds: Bool, vibrations: Bool) {
        self.age = age
        self.overlappingSounds = overlappingSounds
        self.vibrations = vibrations
    }
    
    func reset() {
        // Delete all the data to the defults are used by deleting all their data, so the registered defaults are used
        let defaults = UserDefaults.standard

        defaults.removeObject(forKey: "age")
        defaults.removeObject(forKey: "overlappingSounds")
        defaults.removeObject(forKey: "vibrations")
        
        // Reset the settings values in the UI
        age = 5
        overlappingSounds = false
        vibrations = true
    }
    
}
