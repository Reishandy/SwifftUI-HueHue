//
//  PhotoDetailScreen.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 23/04/26.
//

import SwiftUI

struct PhotoDetailScreen: View {
	@Environment(AppStateManager.self) private var appStateManager
	@Environment(\.dismiss) var dismiss
	
	let photoSource: PhotoSource
	let photoMetadata: PhotoMetadata
	
	@Namespace private var sheetAnimation
	@State private var isSheetPresented = false
	@State private var isToolbarVisible: Bool = true
	@State private var currentSheetDetent: PresentationDetent = .medium
	@State private var isReanalyzeConfirmationPresented: Bool = false
	@State private var isDeleteConfirmationPresented: Bool = false
	@State private var sharaPreview: Image = Image(systemName: "photo")
	
	private var sharablePhoto: SharablePhoto {
		SharablePhoto(id: photoMetadata.phaccessLocalIdentifier, colorPaletteHex: photoMetadata.colorPaletteHex)
	}
	
	var body: some View {
		ZStack {
			PhotoItemView(photoSource: photoSource)
		}
		.frame(maxWidth: .infinity, maxHeight: .infinity)
		.contentShape(Rectangle())
		.ignoresSafeArea()
		.onTapGesture {
			withAnimation(.easeInOut(duration: 2)) {
				isToolbarVisible.toggle()
			}
		}
		.toolbar {
			ToolbarItem(placement: .principal) {
				Text(photoMetadata.categoryRawValue.capitalized)
					.foregroundStyle(photoMetadata.category == .white || photoMetadata.category == .uncategorized ? .black : .white)
					.padding(.horizontal)
					.padding(.vertical, 12)
					.glassEffect(.clear.tint(photoMetadata.category.color))
			}
			
			ToolbarItem(placement: .primaryAction) {
				Button("Reanalyze", systemImage: "arrow.2.squarepath") {
					isReanalyzeConfirmationPresented = true
				}
				.labelStyle(.iconOnly)
				.confirmationDialog(
					"Reanalyze",
					isPresented: $isReanalyzeConfirmationPresented
				) {
					Button("Reanalyze", role: .destructive) {
						appStateManager.reCategorizePhotos(localIdentifiers: [photoMetadata.phaccessLocalIdentifier])
					}
					.buttonStyle(.bordered)
				} message: {
					Text("This Photo will be reanalyzed and might produce different color palette and categorized differently, are you sure you want to proceed?")
				}
			}
			
			ToolbarItem(placement: .bottomBar) {
				ShareLink(
					item: sharablePhoto,
					preview: SharePreview(
						"My Color Remix", // TODO: Change
						image: sharaPreview
					)
				)
			}
			
			ToolbarSpacer(placement: .bottomBar)
			
			ToolbarItem(placement: .bottomBar) {
				Button {
					isSheetPresented = true
				} label: {
					Text("Color Palette")
						.frame(width: 100)
				}
				.buttonStyle(.borderless)
				.padding(.horizontal)
				.padding(.vertical, 12)
				.matchedTransitionSource(id: "sheetSource", in: sheetAnimation)
				.gesture(
					DragGesture()
						.onEnded { value in
							if value.translation.height < -5 {
								isSheetPresented = true
							}
						}
				)
			}
			
			ToolbarSpacer(placement: .bottomBar)
			
			ToolbarItem(placement: .bottomBar) {
				Button("Delete", systemImage: "trash") {
					isDeleteConfirmationPresented = true
				}
				.labelStyle(.iconOnly)
				.confirmationDialog(
					"Delete",
					isPresented: $isDeleteConfirmationPresented
				) {
					Button("Delete Photo", role: .destructive) {
						Task {
							if await deletePhotos(localIdentifiers: [photoMetadata.phaccessLocalIdentifier]) {
								dismiss()
							}
						}
					}
					.buttonStyle(.bordered)
				} message: {
					Text("This Photo will be moved to \"Recently Deleted\", are you sure you want to proceed?")
				}
			}
		}
		.toolbar(.hidden, for: .tabBar)
		.toolbar(isToolbarVisible ? .visible : .hidden, for: .navigationBar, .bottomBar)
		.statusBarHidden(!isToolbarVisible)
		.sheet(isPresented: $isSheetPresented) {
			ColorPaletteView(
				colorPaletteHex: photoMetadata.colorPaletteHex,
				isFullScreen: currentSheetDetent == .large ? true : false
			)
			.presentationDetents([.medium, .large], selection: $currentSheetDetent)
			.navigationTransition(.zoom(sourceID: "sheetSource", in: sheetAnimation))
		}
		.task {
			if let uiImage = await sharablePhoto.renderAsImage(isThumbnail: true) {
				sharaPreview = Image(uiImage: uiImage)
			}
		}
	}
}

#Preview {
	NavigationStack {
		PhotoDetailScreen(
			photoSource: .dummy(UIImage(named: "placeholder")!, "placheolder"),
			photoMetadata: PhotoMetadata(
				phaccessLocalIdentifier: "1",
				category: PhotoCategory.red,
				colorPaletteHex: [UIColor.red.hex, UIColor.blue.hex, UIColor.green.hex, UIColor.yellow.hex, UIColor.purple.hex]
			)
		)
		.environment(AppStateManager())
	}
}
