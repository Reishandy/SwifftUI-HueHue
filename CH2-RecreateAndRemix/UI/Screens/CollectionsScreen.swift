//
//  CollectionsScreen.swift
//  CH2-RecreateAndRemix
//
//  Created by Keiko Serah on 21/04/26.
//

import SwiftUI

struct CollectionsScreen: View {
<<<<<<< HEAD
    var body: some View {
        NavigationStack{
            ZStack {
                VStack(spacing: 20) {
                    Text("Collection")
                        .font(.largeTitle.bold())
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(20)
                    
                    ScrollView {
                        VStack(spacing: 25) {
//                            ZStack{
//                                GlassCardDefault(color: .red)
//                                Triangle()
//                                    .frame(width: 110, height: 80)
//                                    .foregroundStyle(Color.red.opacity(0.5))
//                                    .padding(.leading, 120)
//                                    .padding(.top, 120)
//                                
//                                Triangle()
//                                    .frame(width: 80, height:50)
//                                    .foregroundStyle(Color.red.opacity(0.5))
//                                    .padding(.leading, 20)
//                                    .padding(.top, 150)
//
//                            }
                            
                            ZStack{
                                GlassCardDefault(color: .red)
                                GlassCardShapeRed()
                            }
                            
                            ZStack{
                                GlassCardDefault(color: .orange)
                                GlassCardShapeOrange()
                            }
                            
                            ZStack{
                                GlassCardDefault(color:.yellow)
                                GlassCardShapeYellow()
                            }
                            
                            ZStack{
                                GlassCardDefault(color:.green)
                                GlassCardShapeGreen()
                            }

                            ZStack{
                                GlassCardDefault(color:.blue)
                                GlassCardShapeBlue()
                            }
                            
                            ZStack{
                                GlassCardDefault(color: .purple)
                                GlassCardShapePurple()
                            }
                            
                            ZStack{
                                GlassCardDefault(color: .pink)
                                GlassCardShapePink()
                            }
                            
                            ZStack{
                                GlassCardDefault(color: .brown)
                                GlassCardShapeBrown()
                            }
                            
                            ZStack{
                                GlassCardDefault(color: .white)
                                GlassCardShapeWhite()
                            }
                            
                            ZStack{
                                GlassCardDefault(color: .gray)
                                GlassCardShapeGray()
                            }
                            
                            ZStack{
                                GlassCardDefault(color: .black)
                                GlassCardShapeBlack()
                                
                            }
                            
                            
                            GlassCardDefault(color:.white)
                        }
                        .padding()
                    }
                }
            }
        }
    }
=======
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
>>>>>>> main
}


#Preview {
	CollectionsScreen()
}
