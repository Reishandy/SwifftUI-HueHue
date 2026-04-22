//
//  ShapesView.swift
//  CH2-RecreateAndRemix
//
//  Created by Keiko Serah on 22/04/26.
//

import SwiftUI

struct Triangle: Shape{
    func path (in rect: CGRect) -> Path{
        var path = Path()
        
        path.move(to: CGPoint(x: rect.midX, y:rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y:rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y:rect.maxY))
        
        path.closeSubpath()
        
        return path
    }
}

#Preview {
    Triangle()
        .frame(width: 100, height: 100)
        .foregroundStyle(Color.red.opacity(0.5))
}
