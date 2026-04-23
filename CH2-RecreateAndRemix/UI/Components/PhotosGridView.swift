//
//  PhotosGridView.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 18/04/26.
//

import SwiftUI
import Photos

struct PhotosGridView: View {
	@Namespace private var photoNamespace
	
	let photoSources: [PhotoSource]
	let photoMetadataDict: [String: PhotoMetadata]
	let isRecents: Bool
	let columnCount: Int
	let rowCount: Int
	
	@State private var shouldPad: Bool = false
	@State private var initialScrollDone: Bool = false
	@State private var scrollPosition: ScrollPosition = ScrollPosition()
	
	private var columns: [GridItem] {
		Array(repeating: GridItem(.flexible(), spacing: 2), count: columnCount)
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
		let targetVisualIndex = isRecents ? (columnCount * 2) - 1 : (photoSources.count - 1) - columnCount - 2
		let calculatedIndex = isRecents ? targetVisualIndex - missingItems : targetVisualIndex + missingItems
		
		// Ensure index out bound not happening
		return max(0, min(calculatedIndex, photoSources.count - 1))
	}
	
	init(
		photoSources: [PhotoSource],
		photoMetadatas: [PhotoMetadata],
		isRecents: Bool,
		columnCount: Int,
	) {
		self.photoSources = isRecents ? photoSources.reversed() : photoSources
		self.isRecents = isRecents
		self.columnCount = columnCount
		self.rowCount = (columnCount * 2) - 1
		self.photoMetadataDict = Dictionary(
			uniqueKeysWithValues: photoMetadatas.map { ($0.phaccessLocalIdentifier, $0) }
		)
	}
	
	var body: some View {
		GeometryReader { geometry in
			
			let cellWidth = geometry.size.width / CGFloat(columnCount)
			let cellHeight = geometry.size.height / CGFloat(rowCount)
			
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
						NavigationLink(
							destination: PhotoDetailScreen(
								photoSource: photoSource,
								photoMetadata: photoMetadataDict[photoSource.id] ?? PhotoMetadata(
									phaccessLocalIdentifier: "Placeholder", category: PhotoCategory.uncategorized, colorPaletteHex: []
								)
							)
							.navigationTransition(.zoom(sourceID: photoSource.id, in: photoNamespace))
						) {
							let color = getCategoryColor(
								category: photoMetadataDict[photoSource.id]?.category
							)
							
							ZStack(alignment: .bottomTrailing) {
								PhotoItemView(
									photoSource: photoSource,
									assetTargetSize: CGSize(width: 300, height: 300)
								)
								.frame(width: cellWidth, height: cellHeight)
								.clipShape(RoundedRectangle(cornerRadius: 4))
								
								if isRecents {
									// TODO: Replace shape
									Image(systemName: "circle.fill")
										.font(.title3)
										.foregroundStyle(color)
										.shadow(radius: 6)
										.shadow(radius: 6)
										.padding([.trailing, .bottom], 6)
								}
							}
							.id(photoSource)
							.onAppear {
								if photoSource == photoSources[triggerIndex] {
									shouldPad = isRecents ? false : true
								}
							}
							.onDisappear {
								if photoSource == photoSources[triggerIndex] {
									shouldPad = isRecents ? true : false
								}
							}
							.matchedTransitionSource(id: photoSource.id, in: photoNamespace)
						}
					}
				}
				.scrollTargetLayout()
			}
		}
		.contentMargins(.bottom, 12, for: .scrollContent)
		.contentMargins(.top, 28, for: .scrollContent)
		.padding(.horizontal, 1)
		.scrollPosition($scrollPosition)
		.onAppear {
			// Small delay to let lazy grid render first
			if isRecents && !initialScrollDone {
				DispatchQueue.main.async {
					scrollPosition.scrollTo(edge: .bottom)
					initialScrollDone = true
				}
			}
		}
		.onChange(of: photoSources.count) {
			withAnimation {
				scrollPosition.scrollTo(edge: isRecents ? .bottom : .top)
			}
		}
	}
	
	private func getCategoryColor(category: PhotoCategory?) -> Color {
		guard let category = category else {
			return .white
		}
		
		switch category {
		case .black:
			return .black
		case .blue:
			return .blue
		case .brown:
			return .brown
		case .gray:
			return .gray
		case .green:
			return .green
		case .orange:
			return .orange
		case .pink:
			return .pink.mix(with: .white, by: 0.5)
		case .purple:
			return .purple
		case .red:
			return .red
		case .white:
			return .white
		case .yellow:
			return .yellow
		case .uncategorized:
			return .white
		}
	}
}

#Preview {
	let mockPhotos = (1...91).map { id in
		PhotoSource.dummy(UIImage(named: "placeholder")!, String(id))
	}
	
	PhotosGridView(
		photoSources: mockPhotos,
		photoMetadatas: [],
		isRecents: true,
		columnCount: 3
	)
}
