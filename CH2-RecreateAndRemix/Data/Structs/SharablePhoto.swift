//
//  SharablePhoto.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 24/04/26.
//

import Foundation
import SwiftUI
import Photos
internal import UniformTypeIdentifiers

struct SharablePhoto: Identifiable, Transferable {
	let id: String
	let colorPaletteHex: [String]
	
	static var transferRepresentation: some TransferRepresentation {
		DataRepresentation(exportedContentType: .png) { item in
			let uiImage = await item.renderAsImage()
			return uiImage?.pngData() ?? Data()
		}
	}
	
	@MainActor
	func renderAsImage(isThumbnail: Bool = false) async -> UIImage? {
		let asset = fetchPHassets(localIdentifiers: [self.id])
		let image = await fetchImage(asset: asset.first ?? PHAsset(), targetSize: PHImageManagerMaximumSize)
		
		let viewToRender = SharablePhotoView(image: image, colorPaletteHex: self.colorPaletteHex)
		
		let renderer = ImageRenderer(content: viewToRender)
		renderer.scale = isThumbnail ? 0.5 : 3.0
		return renderer.uiImage
	}
}
