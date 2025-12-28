//
//  CustomToilet.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 6/30/25.
//

import SwiftUI
import SwiftData

@Model
class CustomToilet: @MainActor Codable, Identifiable {
    var name = ""
    var seatFill: Fill
    var cisternFill: Fill
    private(set) var creationDate = Date()
    @Attribute(.unique) private(set) var id = UUID()
    
    init(
        name: String = "",
        seatFill: Fill? = nil,
        cisternFill: Fill? = nil,
        creationDate: Date = Date()
    ) {
        self.name = name
        self.seatFill = seatFill ?? Fill(color: Fill.defaultFill)
        self.cisternFill = cisternFill ?? Fill(gradient: Fill.defaultGradient)
        self.creationDate = creationDate
    }
    
    enum EditingArea: Hashable, CaseIterable, Identifiable {
        case cistern, seat
        var id: String {
            switch self {
            case .cistern: "Cistern"
            case .seat: "Seat"
            }
        }
    }
    
    
    func copy() -> CustomToilet {
        CustomToilet(name: name, seatFill: seatFill, cisternFill: cisternFill)
    }
    
    
    //MARK: - Codable
    
    enum CodingKeys: String, CodingKey {
        case name, seatFill, cisternFill, creationDate
    }
    
    required init(from decoder: any Decoder) throws {
        let cnt = try decoder.container(keyedBy: CodingKeys.self)
        name = try cnt.decode(String.self, forKey: .name)
        creationDate = try cnt.decode(Date.self, forKey: .creationDate)
        cisternFill = try cnt.decode(Fill.self, forKey: .cisternFill)
        seatFill = try cnt.decode(Fill.self, forKey: .seatFill)
    }
    
    @MainActor func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(creationDate, forKey: .creationDate)
        try container.encode(cisternFill, forKey: .cisternFill)
        try container.encode(seatFill, forKey: .seatFill)
    }

}



extension CustomToilet: CustomDebugStringConvertible {
    var debugDescription: String {
        return "<CustomToilet: \(Unmanaged.passUnretained(self).toOpaque())>"
    }
}

