//
//  PhotoMetadata.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 21/04/26.
//

import Foundation
import SwiftUI
import SwiftData

@Model
class PhotoMetadata {
    @Attribute(.unique) var phaccessLocalIdentifier: String
    var category: PhotoCategory
	var categoryRawValue: String
	var colorPaletteHex: [String]
	var dateAdded: Date
    
	init(phaccessLocalIdentifier: String, category: PhotoCategory, colorPaletteHex: [String]) {
        self.phaccessLocalIdentifier = phaccessLocalIdentifier
		self.category = category
		self.categoryRawValue = category.rawValue
		self.colorPaletteHex = colorPaletteHex
		self.dateAdded = .now
    }
}
