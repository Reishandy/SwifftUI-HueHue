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
    let isSynchng: Bool
    let isProcessing: Bool
    
    private var subtitleText: String {
        if isProcessing {
            "Categorizing images \(processedImages)/\(totalImages)"
        } else if isSynchng {
            "Synching metadata"
        } else {
            "\(totalImages) Images"
        }
    }
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("Recents")
                .font(.largeTitle)
                .bold()
                .fixedSize()
            
            HStack {
                Text(subtitleText)
                    .opacity(0.6)
                    .fixedSize()
                    .contentTransition(.interpolate)
                
                if isSynchng {
                    Image(systemName: "arrow.triangle.2.circlepath")
                        .symbolEffect(.rotate, options: .speed(0.8))
                        .opacity(0.6)
                        .font(.caption)
                        .transition(.opacity.combined(with: .scale))
                } else if isProcessing {
                    Image(systemName: "square.grid.2x2")
                        .symbolEffect(.bounce.down, options: .repeat(.periodic(delay: 0.5)))
                        .opacity(0.6)
                        .transition(.opacity.combined(with: .scale))
                }
            }
            .padding(.top, -20)
            .animation(.easeInOut, value: subtitleText)
        }
    }
}

#Preview("Synching") {
    RecentsTitleView(
        totalImages: 4321,
        processedImages: 432,
        isSynchng: true,
        isProcessing: false
    )
}

#Preview("Processing") {
    RecentsTitleView(
        totalImages: 4321,
        processedImages: 432,
        isSynchng: false,
        isProcessing: true
    )
}

#Preview("Static") {
    RecentsTitleView(
        totalImages: 4321,
        processedImages: 432,
        isSynchng: false,
        isProcessing: false
    )
}
