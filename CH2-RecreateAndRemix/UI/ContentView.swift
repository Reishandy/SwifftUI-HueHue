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
	
	@State private var selectedTab: Tab = .recents // TODO:
	@State private var isRecentsSelect: Bool = false
	@State private var selectedPhotos: Set<String> = []
	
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
				
				RecentsScreen(
					photoMetadatas: photoMetadatas,
					isRecentsSelect: isRecentsSelect,
					selectedPhotos: $selectedPhotos
				)
				.tag(Tab.recents)
				.tabItem {
					VStack {
						Image(systemName: "photo.fill.on.rectangle.fill")
						Text(Tab.recents.rawValue.capitalized)
					}
				}
				.toolbarVisibility(isRecentsSelect ? .hidden : .automatic, for: .tabBar)
			}
			.toolbar {
				switch selectedTab {
				case .collections:
					ToolbarItem(placement: .topBarLeading) {
						Text("Collections")
							.font(.largeTitle)
							.bold()
							.fixedSize()
					}
					.sharedBackgroundVisibility(.hidden)
				case .recents:
					ToolbarItem(placement: .topBarLeading) {
						RecentsTitleView(
							totalImages: appStateManager.photoSources.count,
							processedImages: categorizedCount,
							isProcessing: appStateManager.isCategorizing
						)
						.padding(.top, 24)
					}
					.sharedBackgroundVisibility(.hidden)
					
					ToolbarItem(placement: .topBarTrailing) {
						if isRecentsSelect {
							Button("Cancel", systemImage: "xmark") {
								withAnimation {
									isRecentsSelect = false
									selectedPhotos = []
								}
							}
							.labelStyle(.iconOnly)
							.buttonStyle(.glass)
							.padding(.top, 14)
						} else {
							Button("Select") {
								withAnimation {
									isRecentsSelect = true
								}
							}
							.glassEffect(.clear)
							.padding(.top, 14)
						}
					}
					.sharedBackgroundVisibility(.hidden)
					
					if isRecentsSelect {
						ToolbarItem(placement: .bottomBar) {
							Text("\(selectedPhotos.count) Photo\(selectedPhotos.count > 1 ? "s" : "") Selected")
								.bold()
								.fixedSize()
						}
						.sharedBackgroundVisibility(.hidden)
					}
				}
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
