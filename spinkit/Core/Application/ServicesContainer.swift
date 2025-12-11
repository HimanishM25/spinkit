//
//  ServicesContainer.swift
//  spinkit
//
//  Created by Himanish Work on 09/12/25.
//

import Foundation
import SwiftData
import SwiftUI

@MainActor
class ServicesContainer {
    
    let networkClient: NetworkClient
    let spotifyService: SpotifyService
    
    init(modelContainer: ModelContainer) {
        self.networkClient = NetworkClient()
        self.spotifyService = SpotifyService(
            networkClient: self.networkClient,
            modelContext: modelContainer.mainContext
        )
    }
}

    // Custom Environment Key
private struct ServicesKey: EnvironmentKey {
    @MainActor
    static let defaultValue: ServicesContainer = {
        let container = try! ModelContainer(for: SpotifyTokens.self)
        return ServicesContainer(modelContainer: container)
    }()
}

extension EnvironmentValues {
    var services: ServicesContainer {
        get { self[ServicesKey.self] }
        set { self[ServicesKey.self] = newValue }
    }
}
