//
//  ShapesView.swift
//  CH2-RecreateAndRemix
//
//  Created by Keiko Serah on 22/04/26.
//

import SwiftUI

//struct Triangle: Shape{
//    func path (in rect: CGRect) -> Path{
//        var path = Path()
//        
//        path.move(to: CGPoint(x: rect.midX, y:rect.minY))
//        path.addLine(to: CGPoint(x: rect.maxX, y:rect.maxY))
//        path.addLine(to: CGPoint(x: rect.minX, y:rect.maxY))
//        
//        path.closeSubpath()
//        
//        return path
//    }
//}


//#Preview {
//    Triangle()
//        .frame(width: 100, height: 100)
//        .foregroundStyle(Color.red.opacity(0.5))
//}



struct GlassCardShapeBlue: View{
    var body: some View{
        Image("BlueShape2")
            .resizable()
            .frame(width: 130, height: 70)
            .opacity(0.7)
            .padding(.top, 130)
            .padding(.leading, 80)
        
        Image("BlueShape")
            .resizable()
            .frame(width: 50, height: 50)
            .opacity(0.7)
            .padding(.top, 120)
            .padding(.trailing, 200)
        
        Image("BlueShape")
            .resizable()
            .frame(width: 30, height: 30)
            .opacity(0.7)
            .padding(.top, 70)
            .padding(.trailing, 100)
    }
}


struct GlassCardShapeYellow: View{
    var body: some View{
        Image("YellowShape")
            .resizable()
            .frame(width: 100, height: 100)
            .opacity(0.8)
            .padding(.top, 100)
            .padding(.leading, 80)
        
        Image("YellowShape")
            .resizable()
            .frame(width: 50, height: 50)
            .opacity(0.8)
            .padding(.top, 130)
            .padding(.trailing, 200)
        
        Image("YellowShape")
            .resizable()
            .frame(width: 40, height: 40)
            .opacity(0.8)
            .padding(.top, 150)
            .padding(.trailing, 50)
            .rotationEffect(.degrees(45))
    }
}

#Preview{
    GlassCardShapeYellow()
}
