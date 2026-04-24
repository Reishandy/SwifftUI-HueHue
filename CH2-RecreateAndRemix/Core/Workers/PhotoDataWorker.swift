//
//  MetadataSyncWorker.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 21/04/26.
//

import Foundation
import SwiftUI
import SwiftData
import Photos

@ModelActor
actor PhotoDataWorker {
	func syncMetadata(photoSources: [PhotoSource]) async throws {
		let descriptor = FetchDescriptor<PhotoMetadata>()
		let photoMetadatas = try modelContext.fetch(descriptor)
		
		var photoMetadatasSet = Set(photoMetadatas.map { $0.phaccessLocalIdentifier })
		
		for photoSource in photoSources {
			switch photoSource {
			case .real(let asset):
				if photoMetadatasSet.contains(asset.localIdentifier) {
					// If it exist then just ignore and remove from the set
					// so that we can know which photo does not exist on device anymore
					photoMetadatasSet.remove(asset.localIdentifier)
				} else {
					modelContext.insert(PhotoMetadata(phaccessLocalIdentifier: asset.localIdentifier, category: .uncategorized, colorPaletteHex: []))
				}
			case .dummy(_, _):
				continue
			}
		}
		
		for photoMetadata in photoMetadatas where photoMetadatasSet.contains(photoMetadata.phaccessLocalIdentifier) {
			modelContext.delete(photoMetadata)
		}
		
		try modelContext.save()
	}
	
	func categorizePhotos() async throws {
		let uncategorizedRawValue = PhotoCategory.uncategorized.rawValue
		
		while true {
			var descriptor = FetchDescriptor<PhotoMetadata>(
				predicate: #Predicate<PhotoMetadata> { photoMetadata in
					photoMetadata.categoryRawValue == uncategorizedRawValue
				},
				sortBy: [SortDescriptor(\.dateAdded)]
			)
			descriptor.fetchLimit = 1
			
			let metadatas = try modelContext.fetch(descriptor)
			guard let metadata = metadatas.first else { break }
			
			guard let result = await analyzePhoto(phaccessLocalIdentifier: metadata.phaccessLocalIdentifier) else { continue }
			
			metadata.category = result.category
			metadata.categoryRawValue = result.category.rawValue
			metadata.colorPaletteHex = result.colorPaletteHex
			
			try modelContext.save()
		}
	}
	
	func resetPhotoMetadatas(localIdentifiers: Set<String>) async throws {
		let descriptor = FetchDescriptor<PhotoMetadata>(
			predicate: #Predicate<PhotoMetadata> { photoMetadata in
				localIdentifiers.contains(photoMetadata.phaccessLocalIdentifier)
			},
			sortBy: [SortDescriptor(\.dateAdded)]
		)
		let metadatas = try modelContext.fetch(descriptor)
		
		for metadata in metadatas {
			metadata.category = PhotoCategory.uncategorized
			metadata.categoryRawValue = PhotoCategory.uncategorized.rawValue
			metadata.colorPaletteHex = []
		}
		
		try modelContext.save()
	}
	
	private func analyzePhoto(phaccessLocalIdentifier: String) async -> (category: PhotoCategory, colorPaletteHex: [String])? {
		let assets = fetchPHassets(localIdentifiers: [phaccessLocalIdentifier])
		guard let asset = assets.first else { return nil }
		
		let targetSize = CGSize(width: 50, height: 50)
		guard let image = await fetchImage(asset: asset, targetSize: targetSize) else { return nil }
		
		return analyzeImage(image: image)
	}
}
