//
//  RecentsScreen.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 17/04/26.
//

import SwiftUI
import SwiftData
import Photos

struct RecentsScreen: View {
	@Environment(AppStateManager.self) private var appStateManager
	
	@Query private var categorizedPhotos: [PhotoMetadata]
	
	init() {
		// Doing this in init because the Predicate cannot accept when I do
		// metadata.category != PhotoCategory.uncategorized or .uncategorized
		// so need to make it a constant that the predicate can accept
		let uncategorizedRawValue = PhotoCategory.uncategorized.rawValue
		
		// What does predicate do? It is basically a filter for swiftdata
		// that check for a condition before putting in on the result
		// what doe _categorizedPhotos? basically we are accessing
		// the actual variable and not the wrapped @Query
		self._categorizedPhotos = Query(
			filter: #Predicate<PhotoMetadata> { metadata in
				metadata.categoryRawValue != uncategorizedRawValue
			},
			sort: \.phaccessLocalIdentifier
		)
	}
    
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
						processedImages: categorizedPhotos.count,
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
