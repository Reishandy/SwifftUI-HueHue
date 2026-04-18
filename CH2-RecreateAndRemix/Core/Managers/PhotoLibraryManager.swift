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
class PhotoLibraryManager: NSObject {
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

/*
 Doing this for thread safety, since photoLibraryDidChange can be in a bg thread.
 so I am using an extension to let this func live outside the main thread
 and accessed on any thread, and then calling task with main thred to do
 the actual processing after it is triggeed by the bg task.
 
 This happens because when putting this inside the class / main actor
 and i call the unregisterChangeObserver passing the self main thread
 to a possible bg thread i got a warning since swift 6 is concernded
 about thread safety. since passing a main thread self to a global func
 that is most likely will cause some silent problem with thread stuff.
 (dont wanna deal with it since xcode debugger sucksssss)
 
 basically doing this just in case...
 
 ^ Rei
 */
extension PhotoLibraryManager: PHPhotoLibraryChangeObserver {
    
    nonisolated func photoLibraryDidChange(_ changeInstance: PHChange) {
        Task { @MainActor in
            self.fetchPhotos()
        }
    }
}
