//
//  RecentsScreen.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 17/04/26.
//

import SwiftUI
import Photos

struct RecentsScreen: View {
    @Environment(PhotoLibraryManager.self) private var photoManager
    
    var body: some View {
        NavigationStack {
            VStack {
                switch photoManager.authStatus {
                case .notDetermined, .restricted, .denied:
                    PhotosAccessDeniedView()
                case .authorized, .limited:
                    PhotosGridView(assets: photoManager.assets)
                @unknown default:
                    Text("Unknown Error")
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    // TODO: Replace the placeholder
                    RecentsTitleView(
                        totalImages: photoManager.assets.count,
                        isProcessing: false,
                        processedImages: 432
                    )
                    .padding(.top, 32)
                }
                .sharedBackgroundVisibility(.hidden)
            }
        }
    }
}

#Preview {
    let previewManager = PhotoLibraryManager(statusOverride: .authorized)
    
    TabView() {
        Tab("Recents", systemImage: "photo.fill.on.rectangle.fill") {
            RecentsScreen()
                .environment(previewManager)
        }
    }
}
