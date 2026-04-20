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
    @Environment(MetadataSyncManager.self) private var metadataManager
    
    var body: some View {
        NavigationStack {
            VStack {
                switch photoManager.authStatus {
                case .notDetermined, .restricted, .denied:
                    EmptyStateView(
                        iconName: "photo.trianglebadge.exclamationmark",
                        title: "Photos Access Denied",
                        description: "Please allow Photos access in Settings so that we can do our magic!",
                        action: {
                            if let url = URL(string: UIApplication.openSettingsURLString) {
                                UIApplication.shared.open(url)
                            }
                        },
                        actionButtonText: "Open Settings"
                    )
                case .authorized, .limited:
                    if photoManager.photoSources.isEmpty {
                        EmptyStateView(
                            iconName: "photo.on.rectangle.angled",
                            title: "No Photos",
                            description: "Take a few photos, or screenshot this page!"
                        )
                    } else {
                        PhotosGridView(photoSources: photoManager.photoSources, isReversed: true)
                    }
                @unknown default:
                    Text("Unknown Error")
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    // TODO: Optimize the processedImages
                    RecentsTitleView(
                        totalImages: photoManager.photoSources.count,
                        processedImages: 432, // TODO: Replace
                        isSynchng: metadataManager.isSynching,
                        isProcessing: false
                    )
                    .padding(.top, 32)
                }
                .sharedBackgroundVisibility(.hidden)
            }
        }
    }
}

#Preview("Normal") {
    let mockPhotos = (1...67).map { id in
        PhotoSource.dummy(UIImage(named: "placeholder")!, String(id))
    }
    let previewManager = PhotoLibraryManager(photoSourcesOverride: mockPhotos)
    let metadataManager = MetadataSyncManager()
    
    TabView() {
        Tab("Recents", systemImage: "photo.fill.on.rectangle.fill") {
            RecentsScreen()
                .environment(previewManager)
                .environment(metadataManager)
        }
    }
}

#Preview("Access Denied") {
    let previewManager = PhotoLibraryManager()
    let metadataManager = MetadataSyncManager()
    
    TabView() {
        Tab("Recents", systemImage: "photo.fill.on.rectangle.fill") {
            RecentsScreen()
                .environment(previewManager)
                .environment(metadataManager)
        }
    }
}

#Preview("Empty Photos") {
    let previewManager = PhotoLibraryManager(
        photoSourcesOverride: []
    )
    let metadataManager = MetadataSyncManager()
    
    TabView() {
        Tab("Recents", systemImage: "photo.fill.on.rectangle.fill") {
            RecentsScreen()
                .environment(previewManager)
                .environment(metadataManager)
        }
    }
}
