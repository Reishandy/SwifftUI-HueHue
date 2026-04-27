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
                    NavigationLink(
						destination: CategoryScreen(
							category: cat,
							photoSources: photoSources,
							photoMetadatas: photoMetadatas
						)
					) {
						ZStack {
							GlassCardView(category: cat)
							groupShapes(for: cat)
						}
                    }
                }
            }
            .padding()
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
