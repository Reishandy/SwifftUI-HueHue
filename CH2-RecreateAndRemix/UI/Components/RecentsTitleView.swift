//
//  RecentsTitle.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 17/04/26.
//

import SwiftUI

struct RecentsTitleView: View {
    let totalImages: Int
    let processedImages: Int
    let isProcessing: Bool
    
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
                    .contentTransition(.interpolate)
                
                if isProcessing {
                    Image(systemName: "square.grid.2x2")
						.opacity(0.6)
						.font(.caption)
                        .symbolEffect(.bounce.down, options: .repeat(.periodic(delay: 0.5)))
                        .transition(.opacity.combined(with: .scale))
                }
            }
            .padding(.top, -20)
            .animation(.easeInOut, value: isProcessing)
        }
    }
}

#Preview("Processing") {
    RecentsTitleView(
        totalImages: 4321,
        processedImages: 432,
        isProcessing: true
    )
}

#Preview("Static") {
    RecentsTitleView(
        totalImages: 4321,
        processedImages: 432,
        isProcessing: false
    )
}
