//
//  RecentsScreen.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 17/04/26.
//

import SwiftUI

struct RecentsScreen: View {
    @State private var placeholders: [Int] = Array(1...25) // TODO: Replace placholder
    @State private var isAtBottom: Bool = true
    @State private var position: ScrollPosition = ScrollPosition()
    
    private let columns: [GridItem] = [
        GridItem(.flexible(), spacing: 1),
        GridItem(.flexible(), spacing: 1),
        GridItem(.flexible(), spacing: 1)
    ]
    private var isPhotosFillsScreen: Bool {
        // 18 Items will excatly cover all the screen
        // if each photo item's height is excatly 130
        placeholders.count >= 18
    }
    private var photoItemHeight: CGFloat = 130
    private var missingItems: Int {  // TODO: Replace the placeholder
        (3 - (placeholders.count % 3)) % 3
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 1) {
                    // This is for making the grid top and bottom always stays at 3x3 / full
                    // by adding an invinsible element at the top of the grid
                    // only when the lastitem is visible (ie. we are at the bottom of the grid)
                    // This behaviour only happens if the photoImages covers the whole screen
                    // if not, then the scroll would be still on the top
                    // and we can still see the inequal bottom row (eg. we can only see 1 item)
                    // TODO: WARNING! There is a known critical bug
                    // where the app will crash if the user repeatedly scroll up to down
                    // in quick succession when the item is more than 18 but is a small number
                    // like 19-23, this happens very rarely in real usage scenario
                    if missingItems > 0 && isAtBottom && isPhotosFillsScreen {
                        // -2 to prevent ID collision
                        ForEach(-2..<missingItems-2, id: \.self) { _ in
                            Color.clear
                                .aspectRatio(1, contentMode: .fit)
                        }
                    }
                    
                    // TODO: Replace placeholder
                    ForEach(placeholders, id: \.self) { placeholder in
                        PhotoItemView(photoName: "placeholder", height: 130)
                            .id(placeholder)
                            .onAppear {
                                if placeholder == placeholders.last {
                                    isAtBottom = true
                                }
                            }
                            .onDisappear {
                                if placeholder == placeholders.last {
                                    isAtBottom = false
                                }
                            }
                    }
                }
                .scrollTargetLayout()
            }
            .contentMargins(.bottom, 12, for: .scrollContent)
            .contentMargins(.top, 28, for: .scrollContent)
            .padding(.horizontal, 1)
            .scrollPosition($position)
            .onAppear {
                // Small delay to let lazy grid render first
                DispatchQueue.main.async {
                    position.scrollTo(edge: .bottom)
                }
            }
            .onChange(of: placeholders.count) {
                withAnimation {
                    position.scrollTo(edge: .bottom)
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    // TODO: Replace the placeholder
                    RecentsTitleView(totalImages: 4321, isProcessing: false, processedImages: 432)
                        .padding(.top, 32)
                }
                .sharedBackgroundVisibility(.hidden)
                
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Add", systemImage: "plus") {
                        placeholders.append(placeholders.last! + 1)
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Remove", systemImage: "minus") {
                        _ = placeholders.popLast()
                    }
                }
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
