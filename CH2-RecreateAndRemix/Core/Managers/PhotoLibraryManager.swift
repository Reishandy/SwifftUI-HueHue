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
class PhotoLibraryManager {
    var authStatus: PHAuthorizationStatus = .notDetermined
    var photoSources: [PhotoSource] = []
    var loadTask: Task<Void, Never>?
    
    init(photoSourcesOverride: [PhotoSource]? = nil) {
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
    
    func fetchPhotos() async {
        let taskResult = await Task.detached(priority: .userInitiated) {
            let fetchOptions = PHFetchOptions()
            fetchOptions.sortDescriptors = [NSSortDescriptor(key: "creationDate", ascending: false)]
            
            let fetchResult = PHAsset.fetchAssets(with: .image, options: fetchOptions)
            
            var fetchedPhotos: [PhotoSource] = []
            fetchResult.enumerateObjects { asset, _, _ in
                fetchedPhotos.append(.real(asset))
            }
            return fetchedPhotos
        }.value
        
        self.photoSources = taskResult
    }
    
    private func requestAccessAndFetch() async {
        self.authStatus = PHPhotoLibrary.authorizationStatus(for: .readWrite)
        
        if self.authStatus == .notDetermined {
            self.authStatus = await PHPhotoLibrary.requestAuthorization(for: .readWrite)
        }
        
        if self.authStatus == .authorized || self.authStatus == .limited {
            await self.fetchPhotos()
        }
    }
}
