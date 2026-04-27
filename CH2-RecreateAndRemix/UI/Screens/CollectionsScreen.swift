//
//  CollectionsScreen.swift
//  CH2-RecreateAndRemix
//
//  Created by Keiko Serah on 21/04/26.
//

import SwiftUI

struct CollectionsScreen: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 25) {
                // Loop through all colors except 'uncategorized'
                ForEach(PhotoCategory.allCases.filter { $0 != .uncategorized }, id: \.self) { cat in
                    ZStack {
                        GlassCardView(category: cat)
                        
                        // Dynamically pick the shape overlay based on category
                        groupShapes(for: cat)
                    }
                }
            }
            .padding()
        }
    }
    
    // Helper function to return your custom shape views
    @ViewBuilder
    func groupShapes(for category: PhotoCategory) -> some View {
        switch category {
        case .red: GlassCardShapeRed()
        case .orange: GlassCardShapeOrange()
        case .yellow: GlassCardShapeYellow()
        case .green: GlassCardShapeGreen()
        case .blue: GlassCardShapeBlue()
        case .purple: GlassCardShapePurple()
        case .pink: GlassCardShapePink()
        case .brown: GlassCardShapeBrown()
        case .gray: GlassCardShapeGray()
        case .white: GlassCardShapeWhite()
        case .black: GlassCardShapeBlack()
        case .uncategorized: EmptyView()
        }
    }
}


#Preview {
	CollectionsScreen()
}
