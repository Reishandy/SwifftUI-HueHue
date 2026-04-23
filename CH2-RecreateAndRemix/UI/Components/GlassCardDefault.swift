//
//  GlassCardView.swift
//  CH2-RecreateAndRemix
//
//  Created by Keiko Serah on 21/04/26.
//

import SwiftUI

struct GlassCardDefault: View {
    var color: Color
    var body: some View {
        NavigationStack{
            ZStack{
                PhotoDisplay()
                
                RoundedRectangle(cornerRadius: 20)
                    .fill(color.opacity(0.5))
                //                        .fill(.ultraThinMaterial)
                    .frame(width: 300, height: 100)
                
                    .shadow(color: Color.gray, radius: 5)
                    .padding(.top, 100)
                
//                GlassCardShapeBlue()
//                GlassCardShapeYellow()
                
                NavigationLink{
                    RecentsScreen()
                } label:{
                    ZStack{
                        Circle()
                            .fill(Color.white.opacity(0.1))
                            .frame(width: 40)
                            .glassEffect()
                        
                        Image(systemName: "chevron.right")
                            .font(.system(size: 20))
                            .foregroundStyle(Color.black)
                    }
                    .padding(.leading, 220)
                    .padding(.top, 80)
                }
            }
        }
    }
}


struct PhotoDisplay: View {
    var body: some View{
        HStack(spacing: -10){
            Rectangle()
                .fill(Color.gray)
                .frame(width: 80, height: 110)
                .rotationEffect(.degrees(-10))
            
            Rectangle()
                .fill(Color.gray)
                .frame(width: 80, height: 110)
                .rotationEffect(.degrees(8))
                .padding(.bottom, 40)
            
            Rectangle()
                .fill(Color.gray)
                .frame(width: 80, height: 110)
                .rotationEffect(.degrees(-5))
                .padding(.top,20)
            
            Rectangle()
                .fill(Color.gray)
                .frame(width: 80, height: 110)
                .rotationEffect(.degrees(5))
        }
        .padding(.bottom, 20)
    }
}

#Preview {
    GlassCardDefault(color: .yellow)
}
