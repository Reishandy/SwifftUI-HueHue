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
                    EmptyStateView(
                        iconName: "photo.trianglebadge.exclamationmark",
                        title: "Photos Access Denied",
                        description: "Please allow Photos access in Settings so that we can do our magic!.",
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
                        PhotosGridView(photoSources: photoManager.photoSources)
                    }
                @unknown default:
                    Text("Unknown Error")
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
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

#Preview("Normal") {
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

#Preview("Access Denied") {
    let previewManager = PhotoLibraryManager()
    
    TabView() {
        Tab("Recents", systemImage: "photo.fill.on.rectangle.fill") {
            RecentsScreen()
                .environment(previewManager)
        }
    }
}

#Preview("Empty Photos") {
    let previewManager = PhotoLibraryManager(
        statusOverride: .authorized,
        photoSourcesOverride: []
    )
    
    TabView() {
        Tab("Recents", systemImage: "photo.fill.on.rectangle.fill") {
            RecentsScreen()
                .environment(previewManager)
        }
    }
}
