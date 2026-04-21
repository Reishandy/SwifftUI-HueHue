//
//  ColorUtils.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 21/04/26.
//

import Foundation
import SwiftUI
import ColorKit

// TODO: FIX THE COLOR CATEGORY NOT GOOD
nonisolated func analyzeImage(image: UIImage) throws -> (category: PhotoCategory, colorPaletteHex: [String]) {
	let colorPaletteUIColor = try image.dominantColors(with: .best, algorithm: .kMeansClustering)
	if colorPaletteUIColor.isEmpty {
		// Means that it is somehow failed
		return (PhotoCategory.uncategorized, [])
	}
	
	let primaryColor = colorPaletteUIColor.first
	
	var closestCategory: (category: PhotoCategory, distance: CGFloat) = (PhotoCategory.uncategorized, 999.9)
	for category in PhotoCategory.allCases {
		if category == .uncategorized { continue }
		
		guard let categoryColor = UIColor(hex: category.rawValue),
			  let primary = primaryColor else { continue }
		
		let colorDifferenceDistance = categoryColor.difference(from: primary, using: .CIE94).value
		
		if colorDifferenceDistance < closestCategory.distance {
			closestCategory = (category, colorDifferenceDistance)
		}
	}
	
	let colorPaletteHex = colorPaletteUIColor.map { $0.hex }
	
	return (closestCategory.category, colorPaletteHex)
}

nonisolated extension UIColor.ColorDifferenceResult {
	/// A public accessor to get the underlying CGFloat value
	public var value: CGFloat {
		switch self {
		case .indentical(let val),
				.similar(let val),
				.close(let val),
				.near(let val),
				.different(let val),
				.far(let val):
			return val
		}
	}
}
