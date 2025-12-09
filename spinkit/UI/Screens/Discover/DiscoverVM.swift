//
//  DiscoverVM.swift
//  spinkit
//
//  Created by Himanish Work on 09/12/25.
//

import Foundation

@MainActor
@Observable
class DiscoverViewModel {
    
    var albums: [Album] = []
    var likedTracks: [LikedTrack] = []
    var isLoggedIn = false
    
    private let spotifyService: SpotifyService
    
    init(spotifyService: SpotifyService) {
        self.spotifyService = spotifyService
    }
    
    func bootstrapFromPersistedState() async {
        if spotifyService.isLoggedIn {
            self.isLoggedIn = true
            await loadAllData()
        }
    }
    
    func getAuthURL() throws -> URL {
        return try spotifyService.getAuthorizationURL()
    }
    
    func handleLoginCallback(_ callbackURL: URL) async {
        guard let code = URLComponents(string: callbackURL.absoluteString)?
            .queryItems?.first(where: { $0.name == "code" })?.value else { return }
        
        if let success = try? await spotifyService.exchangeCodeForToken(code), success {
            self.isLoggedIn = true
            await loadAllData()
        }
    }
    
    private func loadAllData() async {
        print("Loading Data...")
        async let newReleases = spotifyService.getNewReleases()
        async let liked = spotifyService.getLikedTracks()
        
        do {
            self.albums = try await newReleases
            self.likedTracks = try await liked
            print("Loaded \(albums.count) albums and \(likedTracks.count) liked tracks")
        } catch {
            print("Error loading data: \(error)")
        }
    }
}
