//
//  ContentView.swift
//  spinkit
//
//  Created by Himanish Work on 03/12/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            DiscoverView()
                .tabItem { Label("Discover", systemImage: "safari.fill") }
            
            Text("Library Placeholder")
                .tabItem { Label("Library", systemImage: "music.note.list") }
        }
    }
}
