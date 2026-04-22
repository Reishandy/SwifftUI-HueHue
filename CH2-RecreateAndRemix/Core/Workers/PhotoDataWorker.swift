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
	
	func categorizePhotos(batchSize: Int, imageSize: Int) async throws {
		let uncategorizedRawValue = PhotoCategory.uncategorized.rawValue
		
		while true {
			var descriptor = FetchDescriptor<PhotoMetadata>(
				predicate: #Predicate<PhotoMetadata> { photoMetadata in
					photoMetadata.categoryRawValue == uncategorizedRawValue
				},
				// TODO: SortBy Date Added
			)
			descriptor.fetchLimit = batchSize
			let metadataBatch = try modelContext.fetch(descriptor)
			
			guard !metadataBatch.isEmpty else { break }
			
			let categorizedResults = try await withThrowingTaskGroup(of: (id: PersistentIdentifier, category: PhotoCategory, colors: [String]).self) { group in
				for metadata in metadataBatch {
					let id = metadata.id
					let localID = metadata.phaccessLocalIdentifier
					
					group.addTask {
						let assets = fetchPHassets(localIdentifiers: [localID])
						guard let asset = assets.first else {
							return (id, .uncategorized, [])
						}
						
						let targetSize = CGSize(width: imageSize, height: imageSize)
						guard let image = await fetchImage(asset: asset, targetSize: targetSize) else {
							return (id, .uncategorized, [])
						}
						
						let result = analyzeImage(image: image)
						return (id, result.category, result.colorPaletteHex)
					}
				}
				
				var resultsMap: [PersistentIdentifier: (category: PhotoCategory, colors: [String])] = [:]
				for try await result in group {
					resultsMap[result.id] = (result.category, result.colors)
				}
				return resultsMap
			}
			
			for metadata in metadataBatch {
				if let result = categorizedResults[metadata.id] {
					metadata.category = result.category
					metadata.categoryRawValue = result.category.rawValue
					metadata.colorPaletteHex = result.colors
				}
			}
			
			try modelContext.save()
		}
	}
}
