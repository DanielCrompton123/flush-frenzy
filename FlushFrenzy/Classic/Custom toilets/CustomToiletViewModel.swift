//
//  ClassicViewModel.swift
//  FlushFrenzy
//
//  Created by Daniel Crompton on 8/9/25.
//

import Foundation
import CoreGraphics
import SwiftData
import Photos


@Observable
@MainActor
class CustomToiletViewModel {
    
    
    //MARK: Properties
    var selectedToilet: CustomToilet?
    // Used to open the edit sheet. Points to same object as selectedToilet
    var customizingToilet: CustomToilet?
    
    var congratsIsPresented = false
    var myToiletsShows = false
    
    var context: ModelContext?

    var myToiletsListItemOptions: CustomToilet?
    
    private var customizingToiletIsNew = false
    
    
    // MARK: - Open customize sheet
    func openCustomizeSheet() {
        // Do this by setting the customizingToilet and inserting it to the context
        customizingToiletIsNew = selectedToilet == nil
        
        customizingToilet = selectedToilet ?? CustomToilet()
        
        if customizingToiletIsNew {
            if let context {
                context.insert(customizingToilet!)
            } else {
               print("[ClassicViewModel.openCustomizeSheet]: context is nil so cannot save new toilet to swift data")
            }
        }
    }
    
    
    // MARK: Selection
    
    func select(_ toilet: CustomToilet) {
        // When pressed, select the toilet and dismiss the entire sheet
        selectedToilet = toilet
        myToiletsShows = false
        customizingToilet = nil
    }
    
    func deselect() {
        selectedToilet = nil
        customizingToilet = nil // to dismiss this sheet
    }
    
    func duplicate() {
        guard let toilet = customizingToilet else {
            print("[ClassicViewModel]: Cannot duplicate -- customizingToilet is nil")
            return
        }
        
        // Create a copy, add it to the context and select / customize it
        let copy = toilet.copy()
        copy.name += " copy"
        
        if let context {
            context.insert(copy)
        } else {
            print("ClassicViewModel.duplicate]: context is nil so cannot save duplicate to swift data")
        }
        
        customizingToilet = copy
    }
    
    
    // MARK: Destructive
    
    func discard() {
        // Called by the currently open edit-toilet sheet
        // Dismiss it by setting the customizing toilet to nil
        // Remove the customizingToilet from the context as it was added as soon as it was created. ONLY remove it from the context if this was a new toilet (i.e. if ity was an old one and changes were being discarded, do not delete the entire thing)
        if customizingToiletIsNew {
            
            guard let context else {
                print("[CustomToiletViewModel.discard]: Cannot delete customizingToilet from context as context was nil")
                return
            }
            
            guard let customizingToilet else {
                print("[CustomToiletViewModel.discard]: customizingToilet was nil so cannot discard")
                return
            }
            
            context.delete(customizingToilet)
        }
        
        // NOT save to swift data if selection was not already added (but changes will be persisted, if it was already added)
        self.customizingToilet = nil
        
        // Reset the congrats is presented for next time
        congratsIsPresented = false
    }
    
    func delete() {
        guard let customizingToilet,
              let context else {
            print("[ClassicViewModel]: Cannot delete customizing toilet. It is nil or context was not set")
            return
        }
        
        context.delete(customizingToilet)
        self.customizingToilet = nil
        
        // Reset the congrats is presented for next time
        congratsIsPresented = false
        
    }
    
    
    func delete(_ toilet: CustomToilet) {
        guard let context else {
            print("[ClassicViewModel]: Cannot delete toilet \(toilet.name). Context was not set")
            return
        }
        
        context.delete(toilet)
        self.customizingToilet = nil
        
        // Reset the congrats is presented for next time
        congratsIsPresented = false
        myToiletsShows = false
        myToiletsListItemOptions = nil
    }
    
    
    // MARK: Save
    
    func save() {
        guard let customizingToilet else {
            print("[ClassicViewModel.save]: No customizingToilet -- not saving")
            return
        }
        
        if congratsIsPresented {
            // DO NOT ADD TO SWIFT DATA HERE -- this was done as soon as the toilet was created
            
            // When pressing done on the congrats view
            // - set the selected toilet property to the current toilet
            // - customizingToilet to nil to dismiss the sheet
            selectedToilet = customizingToilet
            self.customizingToilet = nil
            
            // Reset the congrats is presented for next time
            congratsIsPresented = false
        } else {
            congratsIsPresented = true
        }
    }
    
    func saveToPhotos() {
        guard let customizingToilet else {
            print("[ClassicViewModel.saveToPhotos]: Customizing toilet is nil so cannot save to photos")
            return
        }
        
        Task { @MainActor in
            
            guard let image = ToiletView(toilet: customizingToilet).convertToImage(frame: CGSize(width: 1024, height: 1024)) else {
                print("[ClassicViewModel.saveToPhotos]: UIImage was nil so cannot write.")
                TelemetrySignal.customToiletVMSaveToPhotosNoUIImage(customizingToilet)
                return
            }
            
            // Firstly request authorization
            let status = await PHPhotoLibrary.requestAuthorization(for: .addOnly)
            
            guard status == .authorized || status == .limited || status == .restricted else {
                print("[ClasicViewModel.saveToPhotos]: Permission to save was denied. It is: \(status)")
                return
            }
            
            do {
                try await PHPhotoLibrary.shared().performChanges({
                    PHAssetChangeRequest.creationRequestForAsset(from: image)
                    print("[ClasicViewModel.saveToPhotos]: Image saved to Photos!")
                })
            } catch {
                TelemetrySignal.customToiletVMImageWriteFail(error)
                print("[ClasicViewModel.saveToPhotos]: Error saving image: \(error)")
            }
            
        }
    }
}
