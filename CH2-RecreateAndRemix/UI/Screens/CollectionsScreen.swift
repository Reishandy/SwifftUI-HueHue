//
//  CollectionsScreen.swift
//  CH2-RecreateAndRemix
//
//  Created by Keiko Serah on 21/04/26.
//

import SwiftUI

struct CollectionsScreen: View {
	let photoSources: [PhotoSource]
	let photoMetadatas: [PhotoMetadata]
	
    var body: some View {
        ScrollView {
            VStack(spacing: 25) {
				ForEach(PhotoCategory.allCases, id: \.self) { cat in
					let filteredMetadatas = filterMetadata(for: cat)
					let filteredSources = filterSources(for: cat, filteredMetadata: filteredMetadatas)
					
                    NavigationLink(
						destination: CategoryScreen(
							category: cat,
							photoSources: filteredSources,
							photoMetadatas: filteredMetadatas
						)
					) {
						ZStack() {
							PhotoDisplay(photoSources: Array(filteredSources.prefix(4)))
							
							GlassCardView(category: cat)
							
							groupShapes(for: cat)
							
							HStack {
								Text(cat.rawValue.capitalized)
									.foregroundStyle(.white.opacity(0.6))
									.font(.title)
									.bold()
									.shadow(radius: 10)
									.padding(.top, 75)
								
								Spacer()
								
								ZStack{
									Circle()
										.fill(Color.white.opacity(0.1))
										.frame(width: 40)
										.glassEffect()
									
									
									Image(systemName: "chevron.right")
										.font(.system(size: 20))
										.foregroundStyle(Color.black)
								}
							}
							.frame(width: 260)
							.padding(.top, 70)
						}
                    }
                }
            }
            .padding()
			.frame(maxWidth: .infinity)
        }
		.frame(maxWidth: .infinity)
    }
	
	private func filterMetadata(for category: PhotoCategory) -> [PhotoMetadata] {
		return photoMetadatas.filter { $0.category == category }
	}
	
	private func filterSources(for category: PhotoCategory, filteredMetadata: [PhotoMetadata]) -> [PhotoSource] {
		let validIdentifiers = Set(filteredMetadata.map { $0.phaccessLocalIdentifier })
		
		return photoSources.filter { source in
			validIdentifiers.contains(source.id)
		}
	}
}


#Preview {
	let mockPhotos = (1...91).map { id in
		PhotoSource.dummy(UIImage(named: "placeholder")!, String(id))
	}
	
	CollectionsScreen(
		photoSources: mockPhotos, photoMetadatas: []
	)
}
