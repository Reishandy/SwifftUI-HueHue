//
//  PhotoMetadata.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 21/04/26.
//

import Foundation
import SwiftData

@Model
class PhotoMetadata {
    @Attribute(.unique) var phaccessLocalIdentifier: String
    var category: PhotoCategory
	var categoryRawValue: String
    
    init(phaccessLocalIdentifier: String, category: PhotoCategory) {
        self.phaccessLocalIdentifier = phaccessLocalIdentifier
		self.category = category
		self.categoryRawValue = category.rawValue
    }
}
