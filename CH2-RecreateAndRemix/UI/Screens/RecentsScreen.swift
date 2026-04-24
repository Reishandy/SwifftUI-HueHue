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
	@Environment(\.horizontalSizeClass) var horizontalSizeClass
	
	var photoMetadatas: [PhotoMetadata]
	var isRecentsSelect: Bool
	@Binding var selectedPhotos: Set<String>
	
	var body: some View {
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
					PhotosGridView(
						photoSources: appStateManager.photoSources,
						photoMetadatas: photoMetadatas,
						isRecents: true,
						columnCount: horizontalSizeClass == .compact ? 3 : 4,
						isSelect: isRecentsSelect,
						selectedPhotos: $selectedPhotos
					)
				}
			@unknown default:
				Text("Unknown Error")
			}
		}
		.frame(maxWidth: .infinity)
		.ignoresSafeArea()
	}
}

#Preview("Normal") {
	let mockPhotos = (1...67).map { id in
		PhotoSource.dummy(UIImage(named: "placeholder")!, String(id))
	}
	let previewManager = AppStateManager(photoSourcesOverride: mockPhotos)
	
	RecentsScreen(photoMetadatas: [], isRecentsSelect: false, selectedPhotos: .constant(Set<String>()))
		.environment(previewManager)
}

#Preview("Access Denied") {
	let previewManager = AppStateManager()
	
	RecentsScreen(photoMetadatas: [], isRecentsSelect: false, selectedPhotos: .constant(Set<String>()))
		.environment(previewManager)
}

#Preview("Empty Photos") {
	let previewManager = AppStateManager(
		photoSourcesOverride: []
	)
	
	RecentsScreen(photoMetadatas: [], isRecentsSelect: false, selectedPhotos: .constant(Set<String>()))
		.environment(previewManager)
}
