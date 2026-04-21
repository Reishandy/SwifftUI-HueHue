//
//  MetadataSyncManager.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 20/04/26.
//

import Foundation
import SwiftData

@MainActor
@Observable
class MetadataSyncManager {
    var modelContext: ModelContext
    var isSynching: Bool = false
    
    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }
    
    nonisolated func syncMetadata(photoSources: [PhotoSource]) async {
        await MainActor.run {
            self.isSynching = true
        }

        // Fetch metadatas and turn it into set
        // Iterate thru the phtoSource
        // Compare if is on set, if not then add to swiftdata
        // Delete the entry on set
        // Delete in swiftdata for entry that remains on set
        // Save the operat
        
        await MainActor.run {
            self.isSynching = false
        }
    }
}
