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
    
    // This fetches ALL photos from SwiftData
    @Query private var allPhotos: [PhotoMetadata]
    
    // This computes the filtered list based on the selected category
    var filteredPhotos: [PhotoMetadata] {
        allPhotos.filter { $0.category == category }
    }
    
    var body: some View {
        ScrollView {
            if filteredPhotos.isEmpty {
                ContentUnavailableView("No Photos",
                                       systemImage: category.symbol,
                                       description: Text("No images found for the \(category.rawValue) category."))
            } else {
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 100))], spacing: 2) {
                    ForEach(filteredPhotos) { photo in
                        if let asset = fetchPHassets(localIdentifiers: [photo.phaccessLocalIdentifier]).first {
                                                    PhotoItemView(photoSource: .real(asset))
                                                } else {
                                                    // Shows a subtle box if the photo is missing from the phone library
                                                    Rectangle()
                                                        .fill(.gray.opacity(0.1))
                                                        .aspectRatio(1, contentMode: .fill)
                                                }
                    }
                }
                .padding(2)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    CategoryScreen(category: .purple)
        .modelContainer(for: PhotoMetadata.self, inMemory:true)
}
