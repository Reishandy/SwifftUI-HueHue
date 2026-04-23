//
//  CollectionsScreen.swift
//  CH2-RecreateAndRemix
//
//  Created by Keiko Serah on 21/04/26.
//

import SwiftUI

struct CollectionsScreen: View {
	var body: some View {
		// TODO: Fix padding
		ScrollView {
			VStack(spacing: 25) {
				ZStack{
					GlassCardView(color: .red)
					Triangle()
						.frame(width: 110, height: 80)
						.foregroundStyle(Color.red.opacity(0.5))
						.padding(.leading, 120)
						.padding(.top, 120)
					
					Triangle()
						.frame(width: 80, height:50)
						.foregroundStyle(Color.red.opacity(0.5))
						.padding(.leading, 20)
						.padding(.top, 150)
					
				}
				ZStack{
					GlassCardView(color:.blue)
					GlassCardShapeBlue()
				}
				
				ZStack{
					GlassCardView(color:.yellow)
					GlassCardShapeYellow()
				}
				
				
				GlassCardView(color:.white)
			}
		}
	}
}


#Preview {
	CollectionsScreen()
}
