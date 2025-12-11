//
//  spinkitApp.swift
//  spinkit
//
//  Created by Himanish Work on 03/12/25.
//

import SwiftUI
import SwiftData

@main
struct spinkit: App {
    
    let modelContainer: ModelContainer
    @State private var services: ServicesContainer
    
    init() {
            do {
                    // Initialize SwiftData
                self.modelContainer = try ModelContainer(for: SpotifyTokens.self)
                
                    // Initialize the DI Container
                self.services = ServicesContainer(modelContainer: modelContainer)
                
            } catch {
                    // If the database fails to create, the app cannot run.
                    // Crash immediately with a clear error message.
                fatalError("Could not initialize ModelContainer: \(error)")
            }
        }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(modelContainer)
        .environment(\.services, services) // Inject services globally
    }
}
