//
//  SharablePhotoView.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 24/04/26.
//

import SwiftUI

struct SharablePhotoView: View {
	let image: UIImage?
	let colorPaletteHex: [String]
	
	var body: some View {
		if let image {
			Image(uiImage: image)
				.resizable()
				.aspectRatio(contentMode: .fit)
				.frame(width: 500)
		} else {
			Rectangle()
				.foregroundStyle(.gray)
				.aspectRatio(contentMode: .fit)
				.overlay {
					Image(systemName: "exclamationmark.triangle.fill")
						.font(.largeTitle)
						.opacity(0.8)
				}
				.frame(width: 500)
		}
		
		HStack {
			HStack {
				ForEach(colorPaletteHex, id: \..self) { colorHex in
					RoundedRectangle(cornerRadius: 10)
						.foregroundStyle(Color(UIColor(hex: colorHex) ?? UIColor.gray))
						.frame(width: 30, height: 30)
				}
			}
			
			Spacer()
			
			// TODO: Change App Name
			Text("App Name")
				.foregroundStyle(.black.opacity(0.5))
		}
		.frame(maxWidth: .infinity)
		.frame(height: 50)
		.padding(.horizontal, 15)
		.background(.white)
		.padding(.top, -10)
	}
}

#Preview("Normal") {
	SharablePhotoView(
		image: UIImage(named: "placeholder")!,
		colorPaletteHex: [
			UIColor.red.hex,
			UIColor.blue.hex,
			UIColor.green.hex,
			UIColor.yellow.hex,
			"#F1B5CB"
		]
	)
}

#Preview("Nil") {
	SharablePhotoView(
		image: nil,
		colorPaletteHex: []
	)
}

