//
//  PhotoLibraryManager.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 18/04/26.
//

import Foundation
import Photos

@MainActor
@Observable
class PhotoLibraryManager {
    var authStatus: PHAuthorizationStatus = .notDetermined
    var photoSources: [PhotoSource] = []
    
    init(photoSourcesOverride: [PhotoSource]? = nil) {
        // Status override for Preview, needs to be careful with this!
        if let photoSourcesOverride {
            self.authStatus = .authorized
            self.photoSources = photoSourcesOverride
        }
    }
    
    func checkAndRequestAccess() async {
        self.authStatus = PHPhotoLibrary.authorizationStatus(for: .readWrite)
        
        if self.authStatus == .notDetermined {
            self.authStatus = await PHPhotoLibrary.requestAuthorization(for: .readWrite)
        }
    }
    
    func fetchPhotos() async -> [PhotoSource] {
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
        
        return taskResult
    }
}
