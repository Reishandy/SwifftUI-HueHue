//
//  MetadataSyncManager.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 20/04/26.
//

import Foundation

@MainActor
@Observable
class MetadataSyncManager {
    var isSynching: Bool = false
    
    nonisolated func syncMetadata(photoSources: [PhotoSource]) async {
        await MainActor.run {
            self.isSynching = true
        }
        
        // TODO: Remove placeholder
        do {
            try await Task.sleep(for: .seconds(15))
        } catch {
            
        }
        
        await MainActor.run {
            self.isSynching = false
        }
    }
}
