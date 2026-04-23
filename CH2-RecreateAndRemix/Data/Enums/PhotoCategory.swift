//
//  PhotoCategory.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 21/04/26.
//

import Foundation
import SwiftUI

enum PhotoCategory : String, Codable, CaseIterable {
	case black
	case white
	case gray
	case brown
	case red
	case pink
	case orange
	case yellow
	case green
	case blue
	case purple
	case uncategorized
	
	var color: Color {
		switch self {
		case .black:         return .black
		case .blue:          return .blue
		case .brown:         return .brown
		case .gray:          return .gray
		case .green:         return .green
		case .orange:        return .orange
		case .pink:          return .pink.mix(with: .white, by: 0.5)
		case .purple:        return .purple
		case .red:           return .red
		case .yellow:        return .yellow
		case .white, .uncategorized:
			return .white
		}
	}
	
	var symbol: String {
		switch self {
		case .black:         	return "square.fill" // TODO: Change
		case .blue:         	return "circle.fill"
		case .brown:         	return "drop.fill" // TODO: Change
		case .gray:          	return "pentagon.fill" // TODO: Change
		case .green:         	return "leaf.fill"
		case .orange:        	return "seal.fill"
		case .pink:          	return "heart.fill"
		case .purple:        	return "diamond.fill"
		case .red:           	return "triangle.fill"
		case .yellow:        	return "sparkle"
		case .white:			return "cloud.fill" // TODO: Change
		case .uncategorized:	return "questionmark.square.dashed"
		}
	}
}
