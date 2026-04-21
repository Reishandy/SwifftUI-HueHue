//
//  CH2_RecreateAndRemixApp.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 17/04/26.
//

import SwiftUI
import SwiftData

@main
struct CH2_RecreateAndRemixApp: App {
    @State private var appStateManager: AppStateManager = AppStateManager()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(appStateManager.modelContainer)
                .environment(appStateManager.photoLibraryManager)
                .environment(appStateManager.metadataSyncManager)
        }
    }
}
