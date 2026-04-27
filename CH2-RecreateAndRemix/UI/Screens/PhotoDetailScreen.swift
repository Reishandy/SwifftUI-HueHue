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
	@State private var currentZoom: CGFloat = 0.0
	@State private var totalZoom: CGFloat = 1.0
	@State private var currentOffset: CGSize = .zero
	@State private var totalOffset: CGSize = .zero
	@State private var actualImageSize: CGSize = .zero
	
	private var sharablePhoto: SharablePhoto {
		SharablePhoto(id: photoMetadata.phaccessLocalIdentifier, colorPaletteHex: photoMetadata.colorPaletteHex)
	}
	
	var body: some View {
		GeometryReader { geometry in
			let size = geometry.size
			
			ZStack {
				PhotoItemView(photoSource: photoSource, isFit: true) { loadedSize in
					actualImageSize = loadedSize
				}
			}
			.frame(maxWidth: .infinity, maxHeight: .infinity)
			.contentShape(Rectangle())
			.ignoresSafeArea()
			.scaleEffect(totalZoom + currentZoom)
			.offset(x: totalOffset.width + currentOffset.width,
					y: totalOffset.height + currentOffset.height)
			.onTapGesture {
				withAnimation(.easeInOut(duration: 2)) {
					isToolbarVisible.toggle()
				}
			}
			.onTapGesture(count: 2) {
				withAnimation(.spring()) {
					if totalZoom > 1.0 {
						totalZoom = 1.0
						totalOffset = .zero
						currentOffset = .zero
					} else {
						totalZoom = 3.0
					}
				}
			}
			.gesture(
				MagnifyGesture()
					.onChanged { value in
						currentZoom = value.magnification - 1
					}
					.onEnded { value in
						if totalZoom + currentZoom < 1.0 {
							withAnimation(.spring()) {
								totalZoom = 1.0
								currentOffset = .zero
								totalOffset = .zero
							}
						} else {
							totalZoom += currentZoom
						}
						currentZoom = 0
					}
			)
			.simultaneousGesture(
				DragGesture()
					.onChanged { value in
						if (totalZoom + currentZoom) > 1.0 {
							currentOffset = value.translation
						}
					}
					.onEnded { value in
						totalOffset.height += currentOffset.height
						totalOffset.width += currentOffset.width
						currentOffset = .zero
						
						let currentScale = totalZoom + currentZoom
						var renderedWidth = size.width
						var renderedHeight = size.height
						
						if actualImageSize.width > 0 && actualImageSize.height > 0 {
							let widthRatio = size.width / actualImageSize.width
							let heightRatio = size.height / actualImageSize.height
							let fitScale = min(widthRatio, heightRatio)
							
							renderedWidth = actualImageSize.width * fitScale
							renderedHeight = actualImageSize.height * fitScale
						}
						
						let scaledWidth = renderedWidth * currentScale
						let scaledHeight = renderedHeight * currentScale
					
						let maxX = max(0, (scaledWidth - size.width) / 2)
						let maxY = max(0, (scaledHeight - size.height) / 2)
						
						withAnimation(.spring()) {
							totalOffset.width = min(max(totalOffset.width, -maxX), maxX)
							totalOffset.height = min(max(totalOffset.height, -maxY), maxY)
						}
					}
			)
		}
		.frame(maxWidth: .infinity, maxHeight: .infinity)
		.ignoresSafeArea()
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
						"My Photo's Colors",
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
