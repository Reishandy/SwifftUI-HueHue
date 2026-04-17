//
//  PhotoItemView.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 17/04/26.
//

import SwiftUI

struct PhotoItemView: View {
    let photoName: String
    
    var body: some View {
        Image(photoName)
            .resizable()
            .scaledToFill()
            .frame(height: 130)
            .clipShape(RoundedRectangle(cornerRadius: 4))
    }
}

#Preview {
    PhotoItemView(photoName: "placeolder")
}
