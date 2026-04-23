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
	
	var body: some View {
		PhotoItemView(photoSource: photoSource)
			.frame(maxWidth: .infinity, maxHeight: .infinity)
			.ignoresSafeArea()
			.toolbar(.hidden, for: .tabBar)
	}
}

#Preview {
	PhotoDetailScreen(
		photoSource: .dummy(UIImage(named: "placeholder")!, "placheolder"),
		photoMetadata: PhotoMetadata(
			phaccessLocalIdentifier: "1",
			category: PhotoCategory.red,
			colorPaletteHex: [UIColor.black.hex, UIColor.white.hex, UIColor.blue.hex]
		)
	)
}
