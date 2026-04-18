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
    
    init(statusOverride: PHAuthorizationStatus? = nil, photoSourcesOverride: [PhotoSource]? = nil) {
        super.init()
        
        // Status override for Preview, needs to be careful with this!
        if let statusOverride {
            self.authStatus = statusOverride
        } else {
            self.authStatus = PHPhotoLibrary.authorizationStatus(for: .readWrite)
        }
        
        if let photoSourcesOverride {
            self.photoSources = photoSourcesOverride
        } else if authStatus == .authorized || authStatus == .limited {
            self.fetchPhotos()
        }
        
        // Safety so that it is not called when on preview
        if statusOverride == nil || photoSourcesOverride == nil {
            if authStatus == .authorized || authStatus == .limited {
                self.fetchPhotos()
                PHPhotoLibrary.shared().register(self)
            }
        }
    }
    
    deinit {
        PHPhotoLibrary.shared().unregisterChangeObserver(self)
    }
    
    func requestPermission() async {
        if authStatus == .notDetermined {
            let newStatus = await PHPhotoLibrary.requestAuthorization(for: .readWrite)
            self.authStatus = newStatus
            
            if newStatus == .authorized || newStatus == .limited {
                self.fetchPhotos()
            }
        }
    }
    
    /*
     So,I made this function (override?) nonisoated since the deinit unregister
     complains that I am handing of the self main actor to a non main actor environment.
     
     The warning:
     Main actor-isolated conformance of 'PhotoLibraryManager' to 'PHPhotoLibraryChangeObserver'
     cannot be used in nonisolated context; this is an error in the Swift 6 language mode
     
     by making this function (from PHPhotoLibraryChangeObserver) nonisolated, I am telling that
     this function can be accessed outside the main thread (cause it will be accceessed in bg).
     nonisolated means that it can be run on any thread, and after getting called I will run
     a task in main actor / thread to fetch the photos which in turns update the list of photos.
     
     This is for thread safety.
     You can read more with the keyword "Swift Concurrency", or just "Swift nonisolated and Tasks"
     
     ^ Rei
     */
    nonisolated func photoLibraryDidChange(_ changeInstance: PHChange) {
        Task { @MainActor in
            self.fetchPhotos()
        }
    }
    
    private func fetchPhotos() {
        let fetchOptions = PHFetchOptions()
        fetchOptions.sortDescriptors = [NSSortDescriptor(key: "creationDate", ascending: false)]
        
        let fetchResult = PHAsset.fetchAssets(with: .image, options: fetchOptions)
        
        var fetchedPhotos: [PhotoSource] = []
        fetchResult.enumerateObjects { asset, _, _ in
            fetchedPhotos.append(.real(asset))
        }
        
        self.photoSources = fetchedPhotos
    }
}
