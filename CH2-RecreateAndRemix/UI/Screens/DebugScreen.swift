//
//  DebugScreen.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 21/04/26.
//

import SwiftUI
import SwiftData
import Photos
import ColorKit

// TODO: Remove this
struct DebugScreen: View {
	let photoSource: PhotoSource
	let photoMetadata: PhotoMetadata
	
	var body: some View {
		ScrollView {
			VStack(spacing: 10) {
				PhotoItemView(photoSource: photoSource, frameHeight: 400)
				
				Text(photoMetadata.phaccessLocalIdentifier)
				
				Text(photoMetadata.categoryRawValue)
					.padding()
					.border(Color(UIColor(hex: photoMetadata.categoryRawValue) ?? UIColor.clear), width: 5)
				
				ForEach(photoMetadata.colorPaletteHex, id: \..self) { hex in
					HStack {
						Rectangle()
							.foregroundStyle(Color(UIColor(hex: hex) ?? UIColor.clear))
							.aspectRatio(1, contentMode: .fit)
							.frame(height: 100)
							.border(.primary)
						
						Text(hex)
					}
				}
			}
		}
	}
}

#Preview {
	DebugScreen(
		photoSource: .dummy(UIImage(named: "placeholder")!, "placheolder"),
		photoMetadata: PhotoMetadata(
			phaccessLocalIdentifier: "1",
			category: PhotoCategory.red,
			colorPaletteHex: [UIColor.black.hex, UIColor.white.hex, UIColor.blue.hex]
		)
	)
}
