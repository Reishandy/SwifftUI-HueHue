//
//  PhotoAccessDeniedView.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 18/04/26.
//

import SwiftUI

struct PhotoAccessDeniedView: View {
    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: "photo.trianglebadge.exclamationmark")
                .font(.custom("iconExtraLarge", size: 70))
                .opacity(0.5)
            
            VStack(spacing: 8) {
                Text("Photo Access Denied")
                    .font(.title2)
                    .bold()
                
                Text("Please allow us access in Settings so that we can do our magic!.")
                    .opacity(0.5)
                    .multilineTextAlignment(.center)
            }
            
            Button("Open Settings") {
                // This will redirect to the settings page of our app
                if let url = URL(string: UIApplication.openSettingsURLString) {
                    UIApplication.shared.open(url)
                }
            }
            .buttonStyle(.glassProminent)
        }
        .padding()
    }
}

#Preview {
    PhotoAccessDeniedView()
}
