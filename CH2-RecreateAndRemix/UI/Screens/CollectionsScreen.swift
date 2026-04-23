//
//  CollectionsScreen.swift
//  CH2-RecreateAndRemix
//
//  Created by Keiko Serah on 21/04/26.
//

import SwiftUI

struct CollectionsScreen: View {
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
                                GlassCardDefault(color:.blue)
                                GlassCardShapeBlue()
                            }
                            
                            GlassCardDefault(color:.white)
                        }
                        .padding()
                    }
                }
            }
        }
    }
}


#Preview {
    CollectionsScreen()
}
