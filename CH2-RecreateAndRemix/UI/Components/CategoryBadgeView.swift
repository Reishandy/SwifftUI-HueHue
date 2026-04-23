//
//  CategoryBadgeView.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 23/04/26.
//

import SwiftUI

struct CategoryBadgeView: View {
	var category: PhotoCategory
	
	private var color: Color {
		getCategoryColor(category: category)
	}
	
	var body: some View {
		// TODO: Replace shape
		Image(systemName: "circle.fill")
			.font(.title3)
			.foregroundStyle(color)
			.shadow(radius: 6)
			.shadow(radius: 6)
			.padding([.trailing, .bottom], 6)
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
	CategoryBadgeView(category: PhotoCategory.red)
}
