//
//  MetadataSyncWorker.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 21/04/26.
//

import Foundation
import SwiftData
import Photos

@ModelActor
actor MetadataSyncWorker {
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
                    modelContext.insert(PhotoMetadata(phaccessLocalIdentifier: asset.localIdentifier, category: .uncategorized))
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
}
