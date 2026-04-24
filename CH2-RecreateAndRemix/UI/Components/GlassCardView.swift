//
//  GlassCardView.swift
//  CH2-RecreateAndRemix
//
//  Created by Keiko Serah on 21/04/26.
//

import SwiftUI

struct GlassCardView: View {
	var color: Color
	
    var body: some View {
<<<<<<< HEAD:CH2-RecreateAndRemix/UI/Components/GlassCardDefault.swift
        NavigationStack{
            ZStack{
                PhotoDisplay()
                
                RoundedRectangle(cornerRadius: 20)
                    .fill(color.opacity(0.5))
                    .fill(.ultraThinMaterial.opacity(0.18))
                
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(.white.opacity(0.5), lineWidth: 1)
                    )
                    .frame(width: 300, height: 100)
                
                    .shadow(color: Color.gray, radius: 5)
                    .padding(.top, 100)
                
                //                GlassCardShapeBlue()
                //                GlassCardShapeYellow()
                
                //                GlassCardShapeOrange()
//                                GlassCardShapeRed()
                
//                GlassCardShapeGreen()
//                GlassCardShapePurple()
//                GlassCardShapePink()
//                GlassCardShapeBrown()
//                GlassCardShapeGray()
//                GlassCardShapeWhite()
//                GlassCardShapeBlack()
                NavigationLink{
                    CategoryScreen()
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


=======
		ZStack(alignment: .trailing) {
			PhotoDisplay()
			
			RoundedRectangle(cornerRadius: 20)
				.fill(color.opacity(0.5))
				.frame(width: 300, height: 100)
				.shadow(color: Color.gray, radius: 5)
				.padding(.top, 100)
			
			ZStack{
				Circle()
					.fill(Color.white.opacity(0.1))
					.frame(width: 40)
					.glassEffect(.clear)
				
				Image(systemName: "chevron.right")
					.font(.system(size: 20))
					.foregroundStyle(Color.black)
			}
			.padding(.trailing, 20)
			.padding(.top, 80)
		}
    }
}

>>>>>>> main:CH2-RecreateAndRemix/UI/Components/GlassCardView.swift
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
<<<<<<< HEAD:CH2-RecreateAndRemix/UI/Components/GlassCardDefault.swift
    GlassCardDefault(color: .black)
=======
	GlassCardView(color: .red)
>>>>>>> main:CH2-RecreateAndRemix/UI/Components/GlassCardView.swift
}
