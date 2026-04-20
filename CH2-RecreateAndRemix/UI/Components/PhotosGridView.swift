//
//  PhotosGridView.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 18/04/26.
//

import SwiftUI
import Photos

struct PhotosGridView: View {
    let photoSources: [PhotoSource]
    let isReversed: Bool
    let columnCount: Int
    let photoItemHeight: CGFloat
    
    @State private var shouldPad: Bool = false
    @State private var position: ScrollPosition = ScrollPosition()
    
    private var columns: [GridItem] {
        Array(repeating: GridItem(.flexible(), spacing: 1), count: columnCount)
    }
    private var missingItems: Int {
        (columnCount - (photoSources.count % columnCount)) % columnCount
    }
    private var triggerIndex: Int {
        /*
         We target the 2nd row last column of the item index
         this will make the trigger item always stays at that
         2nd row no matter how much the padding is for the 1st row
         
         above is for isReversed, if not then we place thre trigger
         at the 2nd to last row first column.
         */
        let targetVisualIndex = isReversed ? (columnCount * 2) - 1 : (photoSources.count - 1) - columnCount - 2
        let calculatedIndex = isReversed ? targetVisualIndex - missingItems : targetVisualIndex + missingItems
        
        // Ensure index out bound not happening
        return max(0, min(calculatedIndex, photoSources.count - 1))
    }
    
    init(
        photoSources: [PhotoSource],
        isReversed: Bool,
        columnCount: Int = 3,
        photoItemHeight: CGFloat = 130
    ) {
        self.photoSources = isReversed ? photoSources.reversed() : photoSources
        self.isReversed = isReversed
        self.columnCount = columnCount
        self.photoItemHeight = photoItemHeight
    }
    
    var body: some View {
        ScrollView {
            LazyVGrid(
                columns: columns,
                spacing: 1
            ) {
                /*
                 The strategy is to add paddings on top of the grid by the missing
                 ammounts to make a full 3x3 grid. This padding will be added dynamically
                 based on the scroll level indicated by a trigger element.
                 
                 The trigge element choosen is the element at the index 2nd row last col
                 when including the padding, which actually is index 5 if it is 3x3 grid
                 and so 5 - missingItems. diagram:
                 
                 w padd:        wo padd:        w pad:              wo padd:
                 X | X | 0      0 | 1 | 2       X | X | X | 0 | 1   0 | 1 | 2 | 3 | 4
                 1 | 2 |(3)    (3)| 4 | 5       2 | 3 | 4 | 5 |(6)  5 |(6)| 7 | 8 | 9
                 
                 so I choose the real index 3 so that when the padding is gone, the index
                 3 trigger will stay on that ro to prevent infinite loop rendering.
                 
                 The trigger is by if that element is on screen (which means the user is on top)
                 then hide the padding so that we get flush 3x3. but when it is off screen
                 (means the user scroll to the bottom) then add the padding to make the
                 bottom flush 3x3.
                 
                 By default this will only work if the screen is filled and it has excess.
                 
                 But there will be a jitter when moving to top, apple Photos app hides the
                 trigger on the middle of the grid since it is statistically the less amount
                 of time spent there and user will scroll fast and they won't notice.
                 
                 UPDATE:
                 I made this support both reversed and non reversed layot by basically
                 reversing the math, trigger index, and trigger action.
                 
                 ^ Rei
                 */
                if missingItems > 0 && shouldPad {
                    ForEach(0..<missingItems, id: \.self) { _ in
                        Color.clear
                            .aspectRatio(1, contentMode: .fit)
                    }
                }
                
                ForEach(photoSources) { photoSource in
                    // Using opportunistic for thumbnail
                    // 300x300 seems to be a decent size
                    PhotoItemView(
                        photoSource: photoSource,
                        frameHeight: photoItemHeight,
                        assetDeliveryMode: .opportunistic,
                        assetTargetSize: CGSize(width: 300, height: 300)
                    )
                    .id(photoSource)
                    .onAppear {
                        if photoSource == photoSources[triggerIndex] {
                            shouldPad = isReversed ? false : true
                        }
                    }
                    .onDisappear {
                        if photoSource == photoSources[triggerIndex] {
                            shouldPad = isReversed ? true : false
                        }
                    }
                    .overlay {
                        if photoSource == photoSources[triggerIndex] {
                            Image(systemName: "plus")
                                .font(.largeTitle)
                                .foregroundStyle(.black)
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
            if isReversed {
                DispatchQueue.main.async {
                    position.scrollTo(edge: .bottom)
                }
            }
        }
        .onChange(of: photoSources.count) {
            withAnimation {
                position.scrollTo(edge: isReversed ? .bottom : .top)
            }
        }
    }
}

#Preview {
    let mockPhotos = (1...31).map { id in
        PhotoSource.dummy(UIImage(named: "placeholder")!, String(id))
    }
    
    PhotosGridView(
        photoSources: mockPhotos,
        isReversed: true
    )
}
