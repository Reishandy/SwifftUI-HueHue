//
//  CategoryBadgeView.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 23/04/26.
//

import SwiftUI

struct CategoryBadgeView: View {
	var category: PhotoCategory
	
	var body: some View {
		// TODO: Replace shape
		Image(systemName: "circle.fill")
			.font(.title3)
			.foregroundStyle(category.color)
			.shadow(radius: 6)
			.shadow(radius: 6)
			.padding([.trailing, .bottom], 6)
	}
}

#Preview {
	CategoryBadgeView(category: PhotoCategory.red)
}
