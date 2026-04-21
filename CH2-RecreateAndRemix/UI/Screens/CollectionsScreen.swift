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
                
                
                Color(.white)
                    .ignoresSafeArea()
                
                VStack(spacing: 20) {
                    Text("Collection")
                        .font(.largeTitle.bold())
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(20)
                    
                    ScrollView {
                        VStack(spacing: 25) {
                            GlassCardRed()
                            GlassCardBlue()
                            GlassCardDefault()
                            GlassCardDefault()
                        }
                        .padding()
                    }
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
    CollectionsScreen()
}
