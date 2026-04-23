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
	
	@State private var isToolbarVisible: Bool = true
	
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
					.foregroundStyle(.white)
					.padding(.horizontal)
					.padding(.vertical, 12)
					.glassEffect(.clear.tint(photoMetadata.category.color))
			}
			
			ToolbarItem(placement: .bottomBar) {
				// TODO: Sheet
				Text("Color Palette")
					.fixedSize()
					.padding(.horizontal)
					.padding(.vertical, 12)
			}
		}
		.toolbar(.hidden, for: .tabBar)
		.toolbar(isToolbarVisible ? .visible : .hidden, for: .navigationBar, .bottomBar)
		.statusBarHidden(!isToolbarVisible)
	}
}

#Preview {
	NavigationStack {
		PhotoDetailScreen(
			photoSource: .dummy(UIImage(named: "placeholder")!, "placheolder"),
			photoMetadata: PhotoMetadata(
				phaccessLocalIdentifier: "1",
				category: PhotoCategory.red,
				colorPaletteHex: [UIColor.black.hex, UIColor.white.hex, UIColor.blue.hex]
			)
		)
	}
}
