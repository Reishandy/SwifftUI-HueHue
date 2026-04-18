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
    var assets: [PHAsset] = []
    
    init(statusOverride: PHAuthorizationStatus? = nil) {
        // Status override for Preview, needs to be careful with this!
        if let statusOverride {
            self.authStatus = statusOverride
        } else {
            self.authStatus = PHPhotoLibrary.authorizationStatus(for: .readWrite)
        }
        
        if authStatus == .authorized || authStatus == .limited {
            self.fetchPhotos()
        }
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
        
        var fetchedAssets: [PHAsset] = []
        fetchResult.enumerateObjects { asset, _, _ in
            fetchedAssets.append(asset)
        }
        
        self.assets = fetchedAssets
    }
}
