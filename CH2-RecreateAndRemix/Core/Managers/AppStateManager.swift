//
//  AppStateManager.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 20/04/26.
//

import Foundation
import SwiftData
import Photos

@MainActor
@Observable
class AppStateManager: NSObject, PHPhotoLibraryChangeObserver {
    let modelContainer: ModelContainer
    let modelContext: ModelContext
    let photoLibraryManager: PhotoLibraryManager
    let metadataSyncManager: MetadataSyncManager
    
    override init() {
        do {
            self.modelContainer = try ModelContainer(for: PhotoMetadata.self)
            self.modelContext = modelContainer.mainContext
        } catch {
            fatalError("Failed to initialize SwiftData: \(error)")
        }
        
        self.photoLibraryManager = PhotoLibraryManager()
        self.metadataSyncManager = MetadataSyncManager(modelContext: self.modelContext)
        
        super.init()
        
        Task {
            // Check every app load
            await photoLibraryManager.checkAndRequestAccess()
            
            if self.photoLibraryManager.authStatus == .authorized || self.photoLibraryManager.authStatus == .limited {
                let fetchedPhotoSources = await self.photoLibraryManager.fetchPhotos()
                
                await self.metadataSyncManager.syncMetadata(photoSources: fetchedPhotoSources)
            }
        }
        
        PHPhotoLibrary.shared().register(self)
    }
    
    deinit {
        PHPhotoLibrary.shared().unregisterChangeObserver(self)
    }
    
    /*
     So,I made this function (override?) nonisoated since the deinit unregister
     complains that I am handing of the self main actor to a non main actor environment.
     
     The warning:1
     Main actor-isolated conformance of 'PhotoLibraryManager' to 'PHPhotoLibraryChangeObserver'
     cannot be used in nonisolated context; this is an error in the Swift 6 language mode
     
     by making this function (from PHPhotoLibraryChangeObserver) nonisolated, I am telling that
     this function can be accessed outside the main thread (cause it will be accceessed in bg).
     nonisolated means that it can be run on any thread, and after getting called I will run
     a task in main actor / thread to fetch the photos which in turns update the list of photos.
     
     This is for thread safety.
     You can read more with the keyword "Swift Concurrency", or just "Swift nonisolated and Tasks"
     
     P.S. this is the first time I encountered nonisolated so hence why the explanation is here :3
     
     ^ Rei
     */
    nonisolated func photoLibraryDidChange(_ changeInstance: PHChange) {
        Task { @MainActor in
            let fetchedPhotoSources = await self.photoLibraryManager.fetchPhotos()
            
            await self.metadataSyncManager.syncMetadata(photoSources: fetchedPhotoSources)
        }
    }
}
