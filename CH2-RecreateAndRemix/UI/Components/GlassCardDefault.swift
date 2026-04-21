//
//  GlassCardView.swift
//  CH2-RecreateAndRemix
//
//  Created by Keiko Serah on 21/04/26.
//

import SwiftUI

struct GlassCardDefault: View {
    var body: some View {
                ZStack{
                    PhotoDisplay()
                    
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color.blue.opacity(0.1))
                        .fill(.ultraThinMaterial)
                        .frame(width: 300, height: 100)
                    
                        .shadow(color: Color.gray, radius: 5)
                        .padding(.top, 100)
                    
                   
                    ZStack{
                        Circle()
                            .fill(Color.white.opacity(0.1))
                            .fill(.ultraThinMaterial)
                            .frame(width: 40)
                    
                        Image(systemName: "chevron.right")
                            .font(.system(size: 20))
                    }
                    .padding(.leading, 220)
                    .padding(.top, 80)
                    }
    }
}

struct GlassCardRed: View {
    var body: some View {
        NavigationStack {
            ZStack{
                PhotoDisplay()
                ZStack{
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color.red.opacity(0.5))
                    //blur effect?
                    
                        .frame(width: 300, height: 100)
                    
                        .shadow(color: Color.gray, radius: 5)
                        .padding(.top, 100)
                    
                    Image(systemName:"triangle.fill")
                        .font(.system(size:80))
                        .foregroundStyle(.red.opacity(0.6))
                        .padding(.top, 120)
                        .padding(.leading, 100)
                }
                
                NavigationLink{
                    RecentsScreen()
                } label: {
                    ZStack{
                        Circle()
                            .fill(Color.white.opacity(0.1))
                            .fill(.ultraThinMaterial)
                            .frame(width: 40)
                        
                        Image(systemName: "chevron.right")
                            .font(.system(size: 20))
                            .foregroundStyle(.black)
                    }
                    .padding(.leading, 220)
                    .padding(.top, 80)
                }
            }
        }
    }
}

struct GlassCardBlue: View {
    var body: some View {
        ZStack{
            PhotoDisplay()
            ZStack{
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.blue.opacity(0.5))
                //blur effect?
                
                    .frame(width: 300, height: 100)
                
                    .shadow(color: Color.gray, radius: 5)
                    .padding(.top, 100)
                
                    
                
            }
            
            ZStack{
                Circle()
                    .fill(Color.white.opacity(0.1))
                    .fill(.ultraThinMaterial)
                    .frame(width: 40)
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 20))
            }
            .padding(.leading, 220)
            .padding(.top, 80)

        }
    }
}

#Preview {
    GlassCardRed()
}
