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
				NavigationLink(
					destination: RecentsScreen(photoMetadatas: [])
				) {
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
				}
				
				NavigationLink(
					destination: RecentsScreen(photoMetadatas: [])
				) {
					ZStack{
						GlassCardView(color: .blue)
						GlassCardShapeBlue()
					}
				}
				
				NavigationLink(
					destination: RecentsScreen(photoMetadatas: [])
				) {
					ZStack{
						GlassCardView(color: .yellow)
						GlassCardShapeYellow()
					}
				}
				
				
				NavigationLink(
					destination: RecentsScreen(photoMetadatas: [])
				) {
					ZStack{
						GlassCardView(color: .white)
					}
				}
			}
			.frame(maxWidth: .infinity)
		}
	}
}


#Preview {
	CollectionsScreen()
}
