//
//  ContentView.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 17/04/26.
//

import SwiftUI
import Photos

struct ContentView: View {
    @Environment(PhotoLibraryManager.self) private var photoManager
    
    var body: some View {
        TabView() {
            Tab("Collections", systemImage: "rectangle.stack.fill") {
                Text("Collections Page")
            }
            
            Tab("Recents", systemImage: "photo.fill.on.rectangle.fill") {
                RecentsScreen()
            }
        }
        .task {
            if photoManager.authStatus == .notDetermined {
                await photoManager.requestPermission()
            }
        }
    }
}

#Preview {
    let mockPhotos = (1...67).map { id in
        PhotoSource.dummy(UIImage(named: "placeholder")!, String(id))
    }
    let previewManager = PhotoLibraryManager(
        statusOverride: .authorized,
        photoSourcesOverride: mockPhotos
    )
    
    ContentView()
        .environment(previewManager)
}
