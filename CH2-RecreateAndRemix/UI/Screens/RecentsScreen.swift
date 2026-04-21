//
//  RecentsScreen.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 17/04/26.
//

import SwiftUI
import Photos

struct RecentsScreen: View {
    @Environment(AppStateManager.self) private var appStateManager
    
    var body: some View {
        NavigationStack {
            VStack {
				switch appStateManager.authStatus {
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
                    if appStateManager.photoSources.isEmpty {
                        EmptyStateView(
                            iconName: "photo.on.rectangle.angled",
                            title: "No Photos",
                            description: "Take a few photos, or screenshot this page!"
                        )
                    } else {
                        PhotosGridView(photoSources: appStateManager.photoSources, isReversed: true)
                    }
                @unknown default:
                    Text("Unknown Error")
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    RecentsTitleView(
                        totalImages: appStateManager.photoSources.count,
                        processedImages: 432, // TODO: Replace
						isProcessing: appStateManager.isCategorizing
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
    let previewManager = AppStateManager(photoSourcesOverride: mockPhotos)
    
    TabView() {
        Tab("Recents", systemImage: "photo.fill.on.rectangle.fill") {
            RecentsScreen()
                .environment(previewManager)
        }
    }
}

#Preview("Access Denied") {
    let previewManager = AppStateManager()
    
    TabView() {
        Tab("Recents", systemImage: "photo.fill.on.rectangle.fill") {
            RecentsScreen()
                .environment(previewManager)
        }
    }
}

#Preview("Empty Photos") {
    let previewManager = AppStateManager(
        photoSourcesOverride: []
    )
    
    TabView() {
        Tab("Recents", systemImage: "photo.fill.on.rectangle.fill") {
            RecentsScreen()
                .environment(previewManager)
        }
    }
}
