//
//  PhotoDetailScreen.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 23/04/26.
//

import SwiftUI

struct PhotoDetailScreen: View {
	let photoSource: PhotoSource
	let photoMetadata: PhotoMetadata
	
	@Namespace private var sheetAnimation
	@State private var isSheetPresented = false
	@State private var isToolbarVisible: Bool = true
	@State private var currentSheetDetent: PresentationDetent = .medium
	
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
					.foregroundStyle(photoMetadata.category == .white ? .black : .white)
					.padding(.horizontal)
					.padding(.vertical, 12)
					.glassEffect(.clear.tint(photoMetadata.category.color))
			}
			
			ToolbarItem(placement: .primaryAction) {
				// TODO: Recategorize
				Image(systemName: "arrow.2.squarepath")
			}
			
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
							if value.translation.height < -20 {
								isSheetPresented = true
							}
						}
				)
			}
		}
		.toolbar(.hidden, for: .tabBar)
		.toolbar(isToolbarVisible ? .visible : .hidden, for: .navigationBar, .bottomBar)
		.statusBarHidden(!isToolbarVisible)
		.sheet(isPresented: $isSheetPresented) {
			// TODO: Make this slide able from the button
			ColorPaletteView(
				colorPaletteHex: photoMetadata.colorPaletteHex,
				isFullScreen: currentSheetDetent == .large ? true : false
			)
			.presentationDetents([.medium, .large], selection: $currentSheetDetent)
			.navigationTransition(.zoom(sourceID: "sheetSource", in: sheetAnimation))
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
	}
}
