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
                    GlassCardView(color: .red)
                    GlassCardShapeRed()
                }
                
                ZStack{
                    GlassCardView(color: .orange)
                    GlassCardShapeOrange()
                }
                
                ZStack{
                    GlassCardView(color:.yellow)
                    GlassCardShapeYellow()
                }
                
                ZStack{
                    GlassCardView(color:.green)
                    GlassCardShapeGreen()
                }
                
                ZStack{
                    GlassCardView(color:.blue)
                    GlassCardShapeBlue()
                }
                
                ZStack{
                    GlassCardView(color: .purple)
                    GlassCardShapePurple()
                }
                
                ZStack{
                    GlassCardView(color: .pink)
                    GlassCardShapePink()
                }
                
                ZStack{
                    GlassCardView(color: .brown)
                    GlassCardShapeBrown()
                }
                
                ZStack{
                    GlassCardView(color: .white)
                    GlassCardShapeWhite()
                }
                
                ZStack{
                    GlassCardView(color: .gray)
                    GlassCardShapeGray()
                }
                
                ZStack{
                    GlassCardView(color: .black)
                    GlassCardShapeBlack()
                    
                }
                
                
                GlassCardView(color:.white)
            }
            .padding()
            .frame(maxWidth: .infinity)
        }
        .frame(maxWidth: .infinity)
    }
}


#Preview {
    CollectionsScreen()
}
