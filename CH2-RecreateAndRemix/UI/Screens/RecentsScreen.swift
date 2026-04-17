//
//  RecentsScreen.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 17/04/26.
//

import SwiftUI

struct RecentsScreen: View {
    private let columns = [
        GridItem(.flexible(), spacing: 1),
        GridItem(.flexible(), spacing: 1),
        GridItem(.flexible(), spacing: 1)
    ]
    
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 1) {
                    // TODO: Replace the placeholder
                    ForEach(1...102, id: \..self) { _ in
                        PhotoItemView(photoName: "placeholder")
                    }
                }
                .padding(.top, 28)
                .padding(.bottom, 12)
            }
            .defaultScrollAnchor(.bottom)
            .padding(.horizontal, 1)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    RecentsTitleView(totalImages: 4321, isProcessing: false, processedImages: 432)
                        .padding(.top, 32)
                }
                .sharedBackgroundVisibility(.hidden)
            }
        }
    }
}

#Preview {
    TabView() {
        Tab("Recents", systemImage: "photo.fill.on.rectangle.fill") {
            RecentsScreen()
        }
    }
}
