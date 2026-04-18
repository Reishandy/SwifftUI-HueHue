//
//  RecentsScreen.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 17/04/26.
//

import SwiftUI
import Photos

struct RecentsScreen: View {
    @Environment(PhotoLibraryManager.self) private var photoManager
    
    var body: some View {
        NavigationStack {
            VStack {
                switch photoManager.authStatus {
                case .notDetermined, .restricted, .denied:
                    PhotosAccessDeniedView()
                case .authorized, .limited:
                    PhotosGridView(photoSources: photoManager.photoSources.reversed())
                @unknown default:
                    Text("Unknown Error")
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    // TODO: Replace the placeholder
                    RecentsTitleView(
                        totalImages: photoManager.photoSources.count,
                        isProcessing: false,
                        processedImages: 432
                    )
                    .padding(.top, 32)
                }
                .sharedBackgroundVisibility(.hidden)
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
    
    TabView() {
        Tab("Recents", systemImage: "photo.fill.on.rectangle.fill") {
            RecentsScreen()
                .environment(previewManager)
        }
    }
}
