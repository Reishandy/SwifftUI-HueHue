//
//  PhotoItemView.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 17/04/26.
//

import SwiftUI

struct PhotoItemView: View {
    let photoName: String
    var height: CGFloat = 130
    
    var body: some View {
        Image(photoName)
            .resizable()
            .scaledToFill()
            .frame(height: height)
            .clipShape(RoundedRectangle(cornerRadius: 4))
    }
}

#Preview {
    PhotoItemView(photoName: "placeolder")
}
