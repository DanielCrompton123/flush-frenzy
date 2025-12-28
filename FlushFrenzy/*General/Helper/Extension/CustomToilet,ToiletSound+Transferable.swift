//
//  CustomToilet,ToiletSound+Transferable.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 9/5/25.
//

import SwiftUI
internal import UniformTypeIdentifiers


struct FillSnapshot: Sendable, Codable {
    let color: CodableColor?
    let gradient: [CodableColor]?
    let imageData: Data?
    let emoji: Emoji?
}


struct CustomToiletSnapshot: Sendable, Codable {
    let name: String
    let cisternFill: FillSnapshot
    let seatFill: FillSnapshot
}


extension CustomToilet {
    func makeSnapshot() -> CustomToiletSnapshot {
        CustomToiletSnapshot(
            name: name,
            cisternFill: FillSnapshot(
                color: cisternFill.fillColor,
                gradient: cisternFill.gradientColors,
                imageData: cisternFill.imageData,
                emoji: cisternFill.emoji
            ),
            seatFill: FillSnapshot(
                color: seatFill.fillColor,
                gradient: seatFill.gradientColors,
                imageData: seatFill.imageData,
                emoji: seatFill.emoji
            )
        )
    }
    
    
    convenience init(snapshot: CustomToiletSnapshot) {
        self.init(
            name: snapshot.name,
            seatFill: Fill(
                fillColor: snapshot.seatFill.color,
                gradientColors: snapshot.seatFill.gradient,
                imageData: snapshot.seatFill.imageData,
                emoji: snapshot.seatFill.emoji
            ),
            cisternFill: Fill(
                fillColor: snapshot.cisternFill.color,
                gradientColors: snapshot.cisternFill.gradient,
                imageData: snapshot.cisternFill.imageData,
                emoji: snapshot.cisternFill.emoji
            )
        )
    }
}


//MARK: - CustomToilet tranferable

extension CustomToiletSnapshot: Transferable {
    static var transferRepresentation: some TransferRepresentation {
        DataRepresentation(exportedContentType: .png) { snapshot in
            let toilet = CustomToilet(snapshot: snapshot)
            
            // We can also export the toilet as an image
            guard let data = await ToiletView(toilet: toilet)
                .convertToPNG(frame: CGSize(width: 1024, height: 1024))
            else {
                print("[TransferableToilet.PNG rep.]: PNG data was nil. Empty Data returned")
                return Data()
            }
            
            return data
        }
    }
}

extension CustomToilet {
    var transferable: CustomToiletSnapshot {
        makeSnapshot()
    }
}


//MARK: - ToiletSound

extension ToiletSound {
    func makeSnapshot() -> ToiletSoundSnapshot {
        ToiletSoundSnapshot(url: url, name: name)
    }
}

struct ToiletSoundSnapshot: Transferable {
    let url: URL
    let name: String
    var suggestedFilename: String { name }
    
    static var transferRepresentation: some TransferRepresentation {
        // We just want to transfer the AUDIO FILE (DATA FROM THE FILE URL)
        DataRepresentation(exportedContentType: .m4aAudio) { snapshot in
            try await TelemetrySignal.toiletSoundExportingError(snapshot) {
                // exporting
                try Data(contentsOf: snapshot.url)
            }
            
        }
        
        // NO IMPORTING HERE because it doesn't make sense to take a m4a file, and convert it to a toilet sound. It would need more data.
    }
}
