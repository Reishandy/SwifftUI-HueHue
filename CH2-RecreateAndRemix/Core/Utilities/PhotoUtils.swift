//
//  PhotoUtils.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 18/04/26.
//

import Foundation
import SwiftUI
import Photos

func fetchPHassets(localIdentifiers: [String]? = nil) -> PHFetchResult<PHAsset> {
	let fetchOptions = PHFetchOptions()
	fetchOptions.sortDescriptors = [NSSortDescriptor(key: "creationDate", ascending: false)]
	
	if let localIdentifiers {
		return PHAsset.fetchAssets(withLocalIdentifiers: localIdentifiers, options: nil)
	} else {
		return PHAsset.fetchAssets(with: .image, options: fetchOptions)
	}
}

func fetchImage(
    asset: PHAsset,
    deliveryMode: PHImageRequestOptionsDeliveryMode = .opportunistic,
    targetSize: CGSize
) async -> UIImage? {
    let manager = PHImageManager.default()
    let options = PHImageRequestOptions()
    options.isNetworkAccessAllowed = true // iCloud support so that can fetch
    options.deliveryMode = deliveryMode
    
    let fetchedImage: UIImage? = await withCheckedContinuation { continuation in
        manager.requestImage(
            for: asset,
            targetSize: targetSize,
            contentMode: .aspectFill,
            options: options
        ) { result, info in
            let isDegraded = info?[PHImageResultIsDegradedKey] as? Bool ?? false
            if !isDegraded {
                continuation.resume(returning: result)
            }
        }
    }
    
    return fetchedImage
}
