//
//  ContentView.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 17/04/26.
//

import SwiftUI
import SwiftData
import Photos

struct ContentView: View {
	@Environment(AppStateManager.self) private var appStateManager
	
	@Query private var photoMetadatas: [PhotoMetadata]
	private var categorizedCount: Int {
		photoMetadatas.filter { $0.category != .uncategorized }.count
	}
	
	@State private var selectedTab: Tab = .collections
	

	var body: some View {
		NavigationStack {
			TabView(selection: $selectedTab) {
				CollectionsScreen()
					.tag(Tab.collections)
					.tabItem {
						VStack {
							Image(systemName: "rectangle.stack.fill")
							Text(Tab.collections.rawValue.capitalized)
						}
					}
				
				RecentsScreen(photoMetadatas: photoMetadatas)
					.tag(Tab.recents)
					.tabItem {
						VStack {
							Image(systemName: "photo.fill.on.rectangle.fill")
							Text(Tab.recents.rawValue.capitalized)
						}
					}
			}
			.toolbar {
				ToolbarItem(placement: .topBarLeading) {
					switch selectedTab {
					case .collections:
						Text("Collections")
							.font(.largeTitle)
							.bold()
							.fixedSize()
					case .recents:
						RecentsTitleView(
							totalImages: appStateManager.photoSources.count,
							processedImages: categorizedCount,
							isProcessing: appStateManager.isCategorizing
						)
						.padding(.top, 32)
					}
					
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
	let previewManager = AppStateManager(photoSourcesOverride: mockPhotos)
	
	ContentView()
		.environment(previewManager)
}
