//
//  ContentView.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 17/04/26.
//

import SwiftUI
import Photos

struct ContentView: View {
    var body: some View {
        TabView() {
            Tab("Collections", systemImage: "rectangle.stack.fill") {
                Text("Collections Page")
            }
            
            Tab("Recents", systemImage: "photo.fill.on.rectangle.fill") {
                RecentsScreen()
            }
        }
    }
}

#Preview {
    let mockPhotos = (1...67).map { id in
        PhotoSource.dummy(UIImage(named: "placeholder")!, String(id))
    }
    let previewManager = PhotoLibraryManager(photoSourcesOverride: mockPhotos)
    let metadataManager = MetadataSyncManager()
    
    ContentView()
        .environment(previewManager)
        .environment(metadataManager)
}
