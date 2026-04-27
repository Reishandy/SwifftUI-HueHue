//
//  PhotoItemView.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 17/04/26.
//

import SwiftUI
import Photos

struct PhotoItemView: View {
	let photoSource: PhotoSource
	var assetTargetSize: CGSize = PHImageManagerMaximumSize
	var onImageLoaded: ((CGSize) -> Void)? = nil
	
	@State private var imageToShow: UIImage?
	
	var body: some View {
		ZStack {
			if let imageToShow {
				Image(uiImage: imageToShow)
					.resizable()
					.aspectRatio(contentMode: assetTargetSize == PHImageManagerMaximumSize ? .fit : .fill)
			} else {
				Color.gray.opacity(0.6)
					.overlay {
						ProgressView()
					}
					.scaledToFill()
			}
		}
		.task {
			await populateImageToShow()
		}
	}
	
	private func populateImageToShow() async {
		switch photoSource {
		case .real(let asset):
			self.imageToShow = await fetchImage(
				asset: asset,
				targetSize: assetTargetSize
			)
		case .dummy(let uiImage, _):
			self.imageToShow = uiImage
		}
		
		if let size = self.imageToShow?.size {
			onImageLoaded?(size)
		}
	}
}

#Preview {
	PhotoItemView(photoSource: PhotoSource.dummy(UIImage(named: "placeholder")!, "id"))
}
