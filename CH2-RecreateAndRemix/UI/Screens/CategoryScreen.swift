//
//  CategoryScreen.swift
//  CH2-RecreateAndRemix
//
//  Created by Keiko Serah on 23/04/26.
//

import SwiftUI
import SwiftData

struct CategoryScreen: View {
	let category: PhotoCategory
	let photoSources: [PhotoSource]
	let photoMetadatas: [PhotoMetadata]
	
	var body: some View {
		ZStack(alignment: .top) {
			if photoSources.isEmpty {
				ContentUnavailableView(
					"No Photos",
					systemImage: "photo.on.rectangle.angled",
					description: Text("No images found for \(category.rawValue.capitalized) category, take a picture with this color or wait for the categorization!.")
				)
			} else {
				PhotosGridView(
					photoSources: photoSources,
					photoMetadatas: photoMetadatas,
					isRecents: false,
					columnCount: 3
				)
			}
			
			Rectangle()
				.fill(category.color.opacity(0.5))
				.fill(.ultraThinMaterial.opacity(0.18))
				.shadow(radius: 10)
				.frame(height: 145)
			
			groupShapes(for: category)
				.scaleEffect(1.35)
				.padding(.top, -90)
			
			HStack {
				Spacer()
				
				Text(category.rawValue.capitalized)
					.fixedSize()
					.foregroundStyle(.white.opacity(0.6))
					.font(.largeTitle)
					.bold()
					.shadow(radius: 10)
					.padding(.top, 90)
					.padding(.trailing, 20)
					.multilineTextAlignment(.trailing)
			}
			.frame(maxWidth: .infinity)
		}
		.ignoresSafeArea()
	}
}

#Preview {
	let mockPhotos = (1...91).map { id in
		PhotoSource.dummy(UIImage(named: "placeholder")!, String(id))
	}
	
	CategoryScreen(
		category: .blue,
		photoSources: mockPhotos,
		photoMetadatas: []
	)
}
