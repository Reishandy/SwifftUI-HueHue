//
//  CategoryScreen.swift
//  CH2-RecreateAndRemix
//
//  Created by Keiko Serah on 23/04/26.
//

import SwiftUI
import SwiftData

struct CategoryScreen: View {
    @Environment(AppStateManager.self) private var appStateManager
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    
    @Query private var photoMetadatas: [PhotoMetadata]
    
    var body: some View {
        ZStack(alignment: .top) {
//            Rectangle()
//                .frame(height: 200)
            
//            RedTitleView()
            
            BlueTitleView()
            
            PhotosGridView(
                photoSources: appStateManager.photoSources, photoMetadatas: photoMetadatas, isRecents: false, columnCount: 3
            )
            .padding(.top, 200)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .ignoresSafeArea()
    }
}

#Preview {
    let mockPhotos = (1...67).map { id in
        PhotoSource.dummy(UIImage(named: "placeholder")!, String(id))
    }
    let previewManager = AppStateManager(photoSourcesOverride: mockPhotos)
    
    CategoryScreen()
        .environment(previewManager)
}

#Preview {
    CategoryScreen()
}
