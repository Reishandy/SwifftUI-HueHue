//
//  ContentView.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 17/04/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView() {
            Tab("Collections", systemImage: "rectangle.stack.fill") {
                Text("Collections Page")
            }
            
            Tab("Recents", systemImage: "photo.fill.on.rectangle.fill") {
                RecentsScreen()
            }
        }
    }
}

#Preview {
    ContentView()
}
