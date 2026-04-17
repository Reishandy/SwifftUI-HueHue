//
//  RecentsTitle.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 17/04/26.
//

import SwiftUI

struct RecentsTitleView: View {
    let totalImages: Int
    let isProcessing: Bool      // TODO: Replace this with VM later
    let processedImages: Int    // TODO: Replace this with VM later
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("Recents")
                .font(.largeTitle)
                .bold()
                .fixedSize()
            
            HStack {
                Text(isProcessing ? "Categorizing images \(processedImages)/\(totalImages)" : "\(totalImages) Images")
                    .opacity(0.6)
                    .fixedSize()
                
                if isProcessing {
                    ProgressView()
                }
            }
            .padding(.top, -20)
        }
    }
}

#Preview("Processing") {
    RecentsTitleView(
        totalImages: 4321, isProcessing: true, processedImages: 347
    )
}

#Preview("Static") {
    RecentsTitleView(
        totalImages: 4321, isProcessing: false, processedImages: 347
    )
}
