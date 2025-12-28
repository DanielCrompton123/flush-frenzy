//
//  TelemetrySignal.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 10/4/25.
//

import Foundation
import TelemetryDeck

@MainActor
struct TelemetrySignal {
    private init() { }
    
    // MARK: Duration on screens
    static func classicViewAppear() {
        print("classicViewAppear")
        TelemetryDeck.startDurationSignal("classicViewAppear")
    }
    static func classicViewDisappear() {
        print("classicViewDisappear")
        TelemetryDeck.stopAndSendDurationSignal("classicViewDisappear")
    }
    
    static func custoomizeLooAppear() {
        print("custoomizeLooAppear")
        TelemetryDeck.startDurationSignal("custoomizeLooAppear")
    }
    static func custoomizeLooDisappear() {
        print("custoomizeLooDisappear")
        TelemetryDeck.stopAndSendDurationSignal("custoomizeLooDisappear")
    }
    
    static func addSoundAppear() {
        print("addSoundAppear")
        TelemetryDeck.startDurationSignal("addSoundAppear")
    }
    static func addSoundDisappear() {
        print("addSoundDisappear")
        TelemetryDeck.stopAndSendDurationSignal("addSoundDisappear")
    }
    
    static func settingsAppear() {
        print("settingsAppear")
        TelemetryDeck.startDurationSignal("settingsAppear")
    }
    static func settingsDisappear() {
        print("settingsDisappear")
        TelemetryDeck.stopAndSendDurationSignal("settingsDisappear")
    }
    
    // MARK: Toilet view
    static func toiletCanvasCannotFindImage() {
        TelemetryDeck.errorOccurred(id: "ToiletView.toiletCanvas", message: "Cannot find toilet image in Canvas symbols")
    }
    static func convertToImageNoUIImage() {
        TelemetryDeck.errorOccurred(id: "ToiletView.convertToImage", message: "Cannot get UIImage from image renderer")
    }
    static func convertToPNGNoPNGData() {
        TelemetryDeck.errorOccurred(id: "ToiletView.convertToPNG", message: "PNG data from UIImage was nil")
    }
    
    // MARK: Transferable toilet
    static func transferableToiletDecodingFailed<T>(_ data: Data, _ action: @escaping () async throws -> T) async rethrows -> T {
        return try await throwing(id: "ToiletView.transferRepresentation.json.importing", "Cannot decode Data to CustomToilet", ["data": String(describing: data)], action)
    }
    static func transferableToiletEncodingFailed<T>(_ toilet: CustomToiletSnapshot, _ action: @escaping () throws -> T) rethrows -> T {
        return try throwing(id: "ToiletView.transferRepresentation.json.importing", "Cannot encode CustomToilet to Data", ["toilet": String(describing: toilet)], action)
    }
    static func toiletSoundExportingError<T>(_ sound: ToiletSoundSnapshot, action: @escaping () throws -> T) rethrows -> T {
        try throwing(id: "ToiletSound.transferRepresentation.m4aAudio.exporting", "Cannot export toilet sound to data", ["sound": String(describing: sound)], action)
    }
    
    // MARK: Audio file length
    static func audioFileLengthFind(url: URL) {
        TelemetryDeck.errorOccurred(id: "AudioFileLength.find", category: .thrownException, message: "Cannot create audio player", parameters: ["url": url.relativeString])
    }
    static func audioFileLengthFindForResourceNamed(name: String, ext: String?) {
        TelemetryDeck.errorOccurred(id: "AudioFileLength.audioFileLengthFindForResourceNamed", category: .thrownException, parameters: ["name":name, "ext":ext ?? "none"])
    }
    
    // MARK: Audio session helper
    static func audioSessionHelper(_ id: String) {
        TelemetryDeck.errorOccurred(id: "AudioSessionHelper.\(id)", message: "Cannot set category for audio session, or set active")
    }
    
    // MARK: Haptic player
    static func hapticAudioPlayerInitError(error: any Error) {
        TelemetryDeck.errorOccurred(id: "HapticAudioPlayer.init", message: "Error initializing CHHapticEngine", parameters: ["error": error.localizedDescription])
    }
    static func hapticAudioPlayerFileNotFound(_ name: String, _ subdir: String?) {
        TelemetryDeck.errorOccurred(id: "HapticAudioPlayer._play", message: "Filename not found in bundle", parameters: ["filename": name, "subdir": subdir ?? "nil"])
    }
    
    // MARK: toilet sound manager
    static func toiletSoundManagerNoSoundsForCategory(_ category: ToiletSoundCategory) {
        TelemetryDeck.errorOccurred(id: "ToiletSoundManager.randomSoundFile", message: "No sounds found in bundle for this category", parameters: ["cat": String(describing: category)])
    }
    static func toiletSoundManagerCannotCreateFile<T>(url: URL, action: @escaping () throws -> T) rethrows -> T {
        try throwing(id: "ToiletSoundManager.randomSoundFile", "Cannot create AVAudioFile", ["url": url.relativePath], action)
    }
    static func cannotFindUserAddedSounds(_ category: ToiletSoundCategory) {
        TelemetryDeck.errorOccurred(id: "ToiletSoundManager.toiletSoundURLs", category: .thrownException, message: "Cannot fetch toilet sounds from ModelContainerState's context with category", parameters: ["cat": String(describing: category)])
    }
    
    // MARK: Fill editor
    static func fillEditorImageBodyNoData() {
        TelemetryDeck.errorOccurred(id: "FillImagePickerBody.loadImageData", message: "Failed to convert photos picker item to Data")
    }
    static func fillEditorImageBodyLoadDataFailed(_ error: any Error) {
        TelemetryDeck.errorOccurred(id: "FillImagePickerBody.loadImageData", category: .thrownException, message: "Cannot load image data from transferable object", parameters: ["error": error.localizedDescription])
    }
    static func fillEditorNoDefaultImage() {
        TelemetryDeck.errorOccurred(id: "FillEditor.defaultImage", message: "Default toilet background asset not found")
    }
    static func fillEditorErrorConvertingToData() {
        TelemetryDeck.errorOccurred(id: "FillEditor.defaultImage", message: "Could not convert image to data")
    }
    
    // MARK: CustomToiletVM
    static func customToiletVMSaveToPhotosNoUIImage(_ toilet: CustomToilet) {
        TelemetryDeck.errorOccurred(id: "ClassicViewModel.saveToPhotos", message: "UIImage was nil so cannot write to images", parameters: ["toilet": String(describing: toilet)])
    }
    static func customToiletVMImageWriteFail(_ error: any Error) {
        TelemetryDeck.errorOccurred(id: "ClasicViewModel.saveToPhotos", message: "Failed to save to image", parameters: ["error": error.localizedDescription])
    }
    
    // MARK: Toilet sound VM
    static func cannotRecord(_ err: any Error, _ url: URL) {
        TelemetryDeck.errorOccurred(id: "ToiletSoundViewModel.record", message: "Cannot record", parameters: ["error": err.localizedDescription, "url": url.relativePath])
    }
    static func cannotDeleteAudioFile(_ err: any Error, _ url: URL) {
        TelemetryDeck.errorOccurred(id: "ToiletSoundViewModel.delete", message: "Cannot delete file", parameters: ["error": err.localizedDescription, "url": url.relativePath])
    }
    static func cannotPlayPlayer(_ err: any Error, _ url: URL) {
        TelemetryDeck.errorOccurred(id: "ToiletSoundViewModel.playSound", message: "Cannot play audio player", parameters: ["error": err.localizedDescription, "url": url.relativePath])
    }
    
    // MARK: ToiletSound
    static func toiletSoundAudioFileError(_ error: any Error) {
        TelemetryDeck.errorOccurred(id: "ToiletSound.audioFile", message: "Cannot create AVAudioPlayer for reading", parameters: ["error": error.localizedDescription])
    }
    
    
    // MARK: - Helper
    static private func throwing<T>(id: String, _ message: String, _ params: [String:String] = [:], _ action: @escaping () throws -> T) rethrows -> T {
        do {
            return try action()
        } catch {
            TelemetryDeck.errorOccurred(id: id, category: .thrownException, message: message, parameters: params.merging(["error": error.localizedDescription], uniquingKeysWith: { a, b in a }))
            throw error
        }
    }
    static private func throwing<T>(id: String, _ message: String, _ params: [String:String] = [:], _ action: @escaping () async throws -> T) async rethrows -> T {
        do {
            return try await action()
        } catch {
            TelemetryDeck.errorOccurred(id: id, category: .thrownException, message: message, parameters: params.merging(["error": error.localizedDescription], uniquingKeysWith: { a, b in a }))
            throw error
        }
    }
}
