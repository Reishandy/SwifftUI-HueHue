//
//  PhotoLibraryManager.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 18/04/26.
//

import Foundation
import SwiftUI
import Photos

@MainActor
@Observable
class PhotoLibraryManager: NSObject, PHPhotoLibraryChangeObserver {
    var authStatus: PHAuthorizationStatus = .notDetermined
    var photoSources: [PhotoSource] = []
    var loadTask: Task<Void, Never>?
    
    init(photoSourcesOverride: [PhotoSource]? = nil) {
        super.init()
        
        // Status override for Preview, needs to be careful with this!
        if let photoSourcesOverride {
            self.authStatus = .authorized
            self.photoSources = photoSourcesOverride
            return
        }
        
        /*
         Doing this because we need to have the result later on on the sync class.
         so the sync class can wait until we finally get the result instead of running of
         with emptyphotoSources.
         
         basically we are saving the task to a variable that can be observed and waited
         by ohters outside of this class. Other class that needs the photos can do
         await manager.loadTask?.value
         
         ^ Rei
         */
        self.loadTask = Task {
            await self.requestAccessAndFetch()
        }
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
        let fetchResult = self.fetchPhotos()
        
        Task { @MainActor in
            self.photoSources = fetchResult
        }
    }
    
    private func requestAccessAndFetch() async {
        self.authStatus = PHPhotoLibrary.authorizationStatus(for: .readWrite)
        
        if self.authStatus == .notDetermined {
            self.authStatus = await PHPhotoLibrary.requestAuthorization(for: .readWrite)
        }
        
        if self.authStatus == .authorized || self.authStatus == .limited {
            PHPhotoLibrary.shared().register(self)
            
            /*
             I am making the fetchPhotos returns the fetched values instead of setting it
             itself. why? because I can make the fucntion nonisolated to then run it on a
             background task and await the result before setting the photoSources.
             
             Doing this because while the fetch PHasset is fast, the enumerateObjects could
             block the main thread if the photos is a lot even for a few hundred miliseconds.
             by letting it run on background thread then it won't block the main thread.
             
             P.S. the priority .userInitiated means that this is very high priority
             
             ^ Rei
             */
            let fetchResult = await Task.detached(priority: .userInitiated) {
                return self.fetchPhotos()
            }.value
            
            self.photoSources = fetchResult
        }
    }
    
    private nonisolated func fetchPhotos() -> [PhotoSource] {
        let fetchOptions = PHFetchOptions()
        fetchOptions.sortDescriptors = [NSSortDescriptor(key: "creationDate", ascending: false)]
        
        let fetchResult = PHAsset.fetchAssets(with: .image, options: fetchOptions)
        
        var fetchedPhotos: [PhotoSource] = []
        fetchResult.enumerateObjects { asset, _, _ in
            fetchedPhotos.append(.real(asset))
        }
        
        return fetchedPhotos
    }
}
