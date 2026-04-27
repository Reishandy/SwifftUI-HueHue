//
//  ShapesView.swift
//  CH2-RecreateAndRemix
//
//  Created by Keiko Serah on 22/04/26.
//

import SwiftUI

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

struct GlassCardShapeBlack: View{
	var body: some View{
		Image("BlackShape")
			.resizable()
			.frame(width: 60, height: 60)
			.opacity(0.7)
			.padding(.top, 100)
			.padding(.leading, 110)
		
		Image("BlackShape")
			.resizable()
			.frame(width: 20, height: 20)
			.opacity(0.7)
			.padding(.top, 100)
			.padding(.leading, 2)
		
		Image("BlackShape")
			.resizable()
			.frame(width: 30, height: 30)
			.opacity(0.7)
			.padding(.top, 120)
			.padding(.trailing, 110)
			.rotationEffect(.degrees(20))
		
		Image("BlackShape")
			.resizable()
			.frame(width: 30, height: 30)
			.opacity(0.7)
			.padding(.top, 50)
			.padding(.trailing, 250)
			.rotationEffect(.degrees(-20))
	}
}

struct GlassCardShapeWhite: View{
	var body: some View{
		Image("WhiteShape")
			.resizable()
			.frame(width: 120, height: 80)
			.opacity(0.7)
			.padding(.top, 110)
			.padding(.leading, 80)
		
		Image("WhiteShape")
			.resizable()
			.frame(width: 50, height: 30)
			.opacity(0.7)
			.padding(.top, 120)
			.padding(.trailing, 200)
		
		Image("WhiteShape")
			.resizable()
			.frame(width: 30, height: 20)
			.opacity(0.7)
			.padding(.top, 70)
			.padding(.trailing, 100)
	}
}

struct GlassCardShapeGray: View{
	var body: some View{
		Image("GrayShape")
			.resizable()
			.frame(width: 90, height: 80)
			.opacity(0.7)
			.padding(.top, 100)
			.padding(.leading, 70)
		
		Image("GrayShape")
			.resizable()
			.frame(width: 50, height: 45)
			.opacity(0.7)
			.padding(.top, 230)
			.padding(.trailing, 70)
			.rotationEffect(.degrees(45))
		
		Image("GrayShape")
			.resizable()
			.frame(width: 35, height: 30)
			.opacity(0.7)
			.padding(.top, 50)
			.padding(.trailing, 130)
	}
}
struct GlassCardShapeBrown: View{
	var body: some View{
		Image("BrownShape")
			.resizable()
			.frame(width: 100, height: 80)
			.opacity(0.8)
			.padding(.top, 100)
			.padding(.leading, 70)
		
		
		Image("BrownShape")
			.resizable()
			.frame(width: 50, height: 40)
			.opacity(0.8)
			.padding(.top, 230)
			.padding(.trailing, 70)
			.rotationEffect(.degrees(45))
		
		Image("BrownShape")
			.resizable()
			.frame(width: 30, height: 20)
			.opacity(0.8)
			.padding(.top, 50)
			.padding(.trailing, 130)
	}
}
struct GlassCardShapePink: View{
	var body: some View{
		Image("PinkShape")
			.resizable()
			.frame(width: 100, height: 80)
			.opacity(0.7)
			.padding(.top, 100)
			.padding(.leading, 70)
		
		Image("PinkShape")
			.resizable()
			.frame(width: 50, height: 40)
			.opacity(0.7)
			.padding(.top, 130)
			.padding(.trailing, 200)
		
		Image("PinkShape")
			.resizable()
			.frame(width: 30, height: 20)
			.opacity(0.7)
			.padding(.top, 50)
			.padding(.trailing, 130)
	}
}

struct GlassCardShapePurple: View{
	var body: some View{
		Image("PurpleShape")
			.resizable()
			.frame(width: 60, height: 90)
			.opacity(0.7)
			.padding(.top, 100)
			.padding(.leading, 110)
		
		Image("PurpleShape")
			.resizable()
			.frame(width: 20, height: 30)
			.opacity(0.7)
			.padding(.top, 100)
			.padding(.leading, 2)
		
		Image("PurpleShape")
			.resizable()
			.frame(width: 30, height: 50)
			.opacity(0.7)
			.padding(.top, 120)
			.padding(.trailing, 110)
			.rotationEffect(.degrees(20))
		
		Image("PurpleShape")
			.resizable()
			.frame(width: 30, height: 50)
			.opacity(0.7)
			.padding(.top, 50)
			.padding(.trailing, 250)
			.rotationEffect(.degrees(-20))
	}
}

struct GlassCardShapeGreen: View{
	var body: some View{
		Image("GreenShape")
			.resizable()
			.frame(width: 50, height: 90)
			.opacity(0.7)
			.padding(.top, 10)
			.padding(.leading, 150)
			.rotationEffect(.degrees(40))
		
		Image("GreenShape")
			.resizable()
			.frame(width: 30, height: 70)
			.opacity(0.7)
			.padding(.bottom, 100)
			.padding(.trailing, 200)
			.rotationEffect(.degrees(300))
		
		Image("GreenShape")
			.resizable()
			.frame(width: 20, height: 40)
			.opacity(0.7)
			.padding(.top, 120)
			.padding(.trailing, 30)
			.rotationEffect(.degrees(40))
	}
}

struct GlassCardShapeRed: View{
	var body: some View{
		Image("RedShape2")
			.resizable()
			.frame(width: 250, height: 80)
			.padding(.top, 120)
			.padding(.trailing, 10)
	}
}

struct GlassCardShapeOrange: View{
	var body: some View{
		Image("OrangeShape")
			.resizable()
			.frame(width: 100, height: 100)
			.opacity(0.7)
			.padding(.top, 100)
			.padding(.leading, 80)
		
		Image("OrangeShape")
			.resizable()
			.frame(width: 50, height: 50)
			.opacity(0.7)
			.padding(.top, 120)
			.padding(.trailing, 200)
		
		Image("OrangeShape")
			.resizable()
			.frame(width: 30, height: 30)
			.opacity(0.7)
			.padding(.top, 70)
			.padding(.trailing, 100)
	}
}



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
