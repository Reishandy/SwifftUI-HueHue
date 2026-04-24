//
//  CategoryHeaderView.swift
//  CH2-RecreateAndRemix
//
//  Created by Keiko Serah on 23/04/26.
//

import SwiftUI

struct CategoryHeeaderView:View{
    var body: some View{
        
    }
}


struct RedTitleView:View{
    var body: some View{
        ZStack{
            Rectangle()
                .fill(LinearGradient(
                    colors: [Color.red.opacity(0.2), Color.red.opacity(0.5)],
                    startPoint: .top,
                    endPoint: .bottom))
            
            Image("RedShape")
                .resizable()
                .opacity(0.4)
            
            Image("RedShape")
                .resizable()
                .overlay(
                    LinearGradient(colors: [Color.white, Color.red], startPoint: .top, endPoint: .bottom)
                )
                .opacity(0.5)
        }
        .frame(height: 200)
    }
}

struct BlueTitleView:View{
    var body: some View{
        ZStack{
            Rectangle()
                .fill(LinearGradient(
                    colors: [Color.blue.opacity(0.2), Color.blue.opacity(0.5)],
                    startPoint: .top,
                    endPoint: .bottom))
            
            Image("BlueShape")
                .resizable()
                .opacity(0.4)
                .frame(width: 180, height: 180)
                .padding(.leading, 380)
            
            Image("BlueShape")
                .resizable()
                .opacity(0.4)
                .frame(width: 80, height: 80)
                .padding(.trailing, 200)
                .padding(.top, 80)
            
            Image("BlueShape")
                .resizable()
                .opacity(0.4)
                .frame(width: 40, height: 40)
                .padding(.trailing, 100)
                .padding(.bottom, 80)
        }
        .frame(width: 400, height: 200)
    }
}

struct YellowTitleView:View{
    var body: some View{
        ZStack{
            Rectangle()
                .fill(LinearGradient(
                    colors: [Color.yellow.opacity(0.2), Color.yellow.opacity(0.5)],
                    startPoint: .top,
                    endPoint: .bottom))
            
            Image("YellowShape")
                .resizable()
                .opacity(0.4)
                .frame(width: 180, height: 180)
                .padding(.leading, 380)
            
            Image("YellowShape")
                .resizable()
                .opacity(0.4)
                .frame(width: 80, height: 80)
                .padding(.trailing, 200)
                .padding(.top, 80)
            
            Image("YellowShape")
                .resizable()
                .opacity(0.4)
                .frame(width: 40, height: 40)
                .padding(.trailing, 100)
                .padding(.bottom, 80)
        }
        .frame(height: 200)
    }
}


#Preview {
    BlueTitleView()
}
