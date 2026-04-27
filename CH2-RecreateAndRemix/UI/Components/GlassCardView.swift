//
//  GlassCardView.swift
//  CH2-RecreateAndRemix
//
//  Created by Keiko Serah on 21/04/26.
//

import SwiftUI

struct GlassCardView: View {
	var category: PhotoCategory
	
	var body: some View {
		RoundedRectangle(cornerRadius: 20)
			.fill(category.color.opacity(0.5))
			.fill(.ultraThinMaterial.opacity(0.18))
			.overlay(
				RoundedRectangle(cornerRadius: 20)
					.stroke(.white.opacity(0.5), lineWidth: 1)
			)
			.frame(width: 300, height: 100)
			.shadow(color: Color.gray, radius: 5)
			.padding(.top, 100)
	}
}

struct PhotoDisplay: View {
	let photoSources: [PhotoSource]
	
	var body: some View{
		HStack(spacing: -10){
			safePhotoView(at: 0)
				.rotationEffect(.degrees(-10))
			
			safePhotoView(at: 1)
				.rotationEffect(.degrees(8))
				.padding(.bottom, 40)
			
			safePhotoView(at: 2)
				.clipShape(RoundedRectangle(cornerRadius: 10))
				.rotationEffect(.degrees(-5))
				.padding(.top, 20)
				.padding(.trailing, 10)
			
			safePhotoView(at: 3)
				.clipShape(RoundedRectangle(cornerRadius: 10))
				.rotationEffect(.degrees(5))
		}
		.padding(.bottom, 20)
	}
	
	@ViewBuilder
	private func safePhotoView(at index: Int) -> some View {
		if photoSources.indices.contains(index) {
			PhotoItemView(photoSource: photoSources[index], assetTargetSize: CGSize(width: 80, height: 110), isFit: true)
				.clipShape(RoundedRectangle(cornerRadius: 10))
				.frame(width: 80, height: 110)
		} else {
			RoundedRectangle(cornerRadius: 10)
				.fill(Color.gray.mix(with: .white, by: 0.5))
				.frame(width: 80, height: 110)
		}
	}
}

#Preview {
	let mockPhotos = (1...4).map { id in
		PhotoSource.dummy(UIImage(named: "placeholder")!, String(id))
	}
	
	ZStack {
		PhotoDisplay(photoSources: mockPhotos)
		GlassCardView(category: .blue)
	}
}
