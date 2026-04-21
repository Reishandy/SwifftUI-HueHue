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
		var hasMoreMetadata = true
		
		while hasMoreMetadata {
			var descriptor = FetchDescriptor<PhotoMetadata>(
				predicate: #Predicate<PhotoMetadata> { photoMetadata in
					photoMetadata.categoryRawValue == uncategorizedRawValue
				},
			)
			descriptor.fetchLimit = 20
			let metadataBatch = try modelContext.fetch(descriptor)
			
			if metadataBatch.isEmpty {
				hasMoreMetadata = false
				break
			}
			
			let batchDictionary = Dictionary(uniqueKeysWithValues: metadataBatch.map { ($0.phaccessLocalIdentifier, $0) })
			let assets: [PHAsset] = await fetchPHassets(localIdentifiers: metadataBatch.map { $0.phaccessLocalIdentifier })
			
			let categorizedResults = await withTaskGroup(
				of: (category: PhotoCategory, colorPaletteHex: [String], id: String).self
			) { group in
				for asset in assets {
					group.addTask {
						if let image = await fetchImage(asset: asset, targetSize: CGSize(width: 100, height: 100)),
							let result = try? await analyzeImage(image: image) {
							return (result.category, result.colorPaletteHex, asset.localIdentifier)
						}
						return (PhotoCategory.uncategorized, [], asset.localIdentifier)
					}
				}
				
				var results = [(category: PhotoCategory, colorPaletteHex: [String], id: String)]()
				for await result in group {
					results.append(result)
				}
				return results
			}
			
			for result in categorizedResults {
				print(result)
				
				if let model = batchDictionary[result.id] {
					model.category = result.category
					model.categoryRawValue = result.category.rawValue
					model.colorPaletteHex = result.colorPaletteHex
				}
			}
			
			try modelContext.save()
		}
	}
}
