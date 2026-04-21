//
//  PhotoUtils.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 18/04/26.
//

import Foundation
import SwiftUI
import Photos

func fetchPHassets(localIdentifiers: [String]? = nil) -> [PHAsset] {
	let fetchOptions = PHFetchOptions()
	fetchOptions.sortDescriptors = [NSSortDescriptor(key: "creationDate", ascending: false)]
	
	var fetchResult: PHFetchResult<PHAsset> = PHFetchResult<PHAsset>()
	if let localIdentifiers {
		let fetchResult = PHAsset.fetchAssets(withLocalIdentifiers: localIdentifiers, options: nil)
	} else {
		let fetchResult = PHAsset.fetchAssets(with: .image, options: fetchOptions)
	}
	
	var phassets: [PHAsset] = []
	fetchResult.enumerateObjects { asset, _, _ in
		phassets.append(asset)
	}
	return phassets
}

func fetchImage(
    asset: PHAsset,
    targetSize: CGSize,
	isLowRes: Bool = false
) async -> UIImage? {
    let manager = PHImageManager.default()
    let options = PHImageRequestOptions()
    options.isNetworkAccessAllowed = true // iCloud support so that can fetch
	options.deliveryMode = isLowRes ? .fastFormat : .highQualityFormat
    
	return await withCheckedContinuation { continuation in
		var didResume = false
		
		manager.requestImage(
			for: asset,
			targetSize: targetSize,
			contentMode: .aspectFill,
			options: options
		) { result, info in
			if !didResume {
				didResume = true
				continuation.resume(returning: result)
			}
		}
	}
}

func fetchMultipleImages(
	assets: [PHAsset],
	targetSize: CGSize
) async -> [UIImage] {
	return await withTaskGroup(of: UIImage?.self) { group in
		for asset in assets {
			group.addTask {
				return await fetchImage(asset: asset, targetSize: targetSize)
			}
		}
		
		var images = [UIImage]()
		for await image in group {
			if let image = image {
				images.append(image)
			}
		}
		return images
	}
}
