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
	@State private var isReanalyzeConfirmationPresented: Bool = false
	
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
					
					if isRecentsSelect {
						ToolbarItem(placement: .topBarTrailing) {
							let disabled = selectedPhotos.isEmpty
							
							Image(systemName: "arrow.2.squarepath")
								.opacity(disabled ? 0.3 : 1)
								.onTapGesture {
									if !disabled {
										isReanalyzeConfirmationPresented = true
									}
								}
								.confirmationDialog(
									"Reanalyze",
									isPresented: $isReanalyzeConfirmationPresented
								) {
									Button("Reanalyze", role: .destructive) {
										isRecentsSelect = false
										selectedPhotos = []
										appStateManager.reCategorizePhotos(localIdentifiers: selectedPhotos)
									}
									.buttonStyle(.bordered)
								} message: {
									Text("\(selectedPhotos.count) Photo\(selectedPhotos.count > 1 ? "s" : "") will be reanalyzed and might produce different color palette and categorized differently, are you sure you want to proceed?")
								}
						}
						
						ToolbarSpacer(placement: .topBarTrailing)
						
						ToolbarItem(placement: .topBarTrailing) {
							Menu {
								Button("Select All") {
									selectedPhotos = Set(photoMetadatas.map { $0.phaccessLocalIdentifier })
								}
								.disabled(selectedPhotos.count == photoMetadatas.count)
								
								Button("Select None") {
									selectedPhotos = []
								}
								.disabled(selectedPhotos.isEmpty)
							} label: {
								Image(systemName: "ellipsis")
							}
						}
						
						ToolbarItem(placement: .topBarTrailing) {
							Image(systemName: "xmark")
								.onTapGesture {
									withAnimation {
										isRecentsSelect = false
										selectedPhotos = []
									}
								}
						}
					} else {
						ToolbarItem(placement: .topBarTrailing) {
							Text("Select")
								.padding(10)
								.onTapGesture {
									withAnimation {
										isRecentsSelect = true
									}
								}
						}
					}
					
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
