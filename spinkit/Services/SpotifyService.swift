//
//  SpotifyService.swift
//  spinkit
//
//  Created by Himanish Work on 09/12/25.
//

import Foundation
import SwiftData

class SpotifyService {
    
    private var accessToken: String?
    private var refreshToken: String?
    
    private let networkClient: NetworkClient
    private let modelContext: ModelContext
    
        // Computed property to check login status
    var isLoggedIn: Bool {
        return accessToken != nil
    }
    
    init(networkClient: NetworkClient, modelContext: ModelContext) {
        self.networkClient = networkClient
        self.modelContext = modelContext
        fetchSavedTokens()
    }
    
        // MARK: - SwiftData Management
    private func fetchSavedTokens() {
        let descriptor = FetchDescriptor<SpotifyTokens>()
        if let saved = try? modelContext.fetch(descriptor).first {
            self.accessToken = saved.savedAccessToken
            self.refreshToken = saved.savedRefreshToken
            print("✅ Tokens loaded.")
        }
    }
    
    private func saveTokens(accessToken: String, refreshToken: String) {
            // Clear old tokens
        let descriptor = FetchDescriptor<SpotifyTokens>()
        if let objects = try? modelContext.fetch(descriptor) {
            for obj in objects { modelContext.delete(obj) }
        }
            // Save new
        let newTokens = SpotifyTokens(savedAccessToken: accessToken, savedRefreshToken: refreshToken)
        modelContext.insert(newTokens)
        try? modelContext.save()
    }
    
        // MARK: - Auth
    func getAuthorizationURL() throws -> URL {
        let redirectURI = "com.kfene8.spinkit://callback"
        let scopes = "user-read-private user-library-read"
        
        var components = URLComponents(url: SpotifyConstants.authorizationURL, resolvingAgainstBaseURL: false)!
        components.queryItems = [
            URLQueryItem(name: "client_id", value: SpotifySecrets.clientID),
            URLQueryItem(name: "response_type", value: "code"),
            URLQueryItem(name: "redirect_uri", value: redirectURI),
            URLQueryItem(name: "scope", value: scopes)
        ]
        return components.url!
    }
    
    func exchangeCodeForToken(_ code: String) async throws -> Bool {
        let clientID = SpotifySecrets.clientID
        let clientSecret = SpotifySecrets.clientSecret
        
        guard let data = "\(clientID):\(clientSecret)".data(using: .utf8) else { throw NetworkError.invalidResponse }
        let base64 = data.base64EncodedString()
        
        let headers = [
            "Authorization": "Basic \(base64)",
            "Content-Type": "application/x-www-form-urlencoded"
        ]
        
        let redirectURI = "com.kfene8.spinkit://callback"
        let bodyString = "grant_type=authorization_code&code=\(code)&redirect_uri=\(redirectURI)"
        
        let response: UserTokenResponse = try await networkClient.post(
            url: SpotifyConstants.tokenURL,
            headers: headers,
            body: bodyString.data(using: .utf8)
        )
        
        self.accessToken = response.accessToken
        self.refreshToken = response.refreshToken
        saveTokens(accessToken: response.accessToken, refreshToken: response.refreshToken)
        return true
    }
    
        // MARK: - Data Fetching
    func getNewReleases() async throws -> [Album] {
        guard let token = accessToken else { throw NetworkError.authFailed("No Token") }
        let headers = ["Authorization": "Bearer \(token)"]
        let response: NewReleasesResponse = try await networkClient.get(url: SpotifyConstants.newReleasesURL, headers: headers)
        return response.albums.items
    }
    
    func getLikedTracks() async throws -> [LikedTrack] {
        guard let token = accessToken else { throw NetworkError.authFailed("No Token") }
        let headers = ["Authorization": "Bearer \(token)"]
        
        var components = URLComponents(url: SpotifyConstants.likedTracksURL, resolvingAgainstBaseURL: false)!
        components.queryItems = [URLQueryItem(name: "limit", value: "50")]
        
        let response: LikedTracksResponse = try await networkClient.get(url: components.url!, headers: headers)
        return response.items
    }
}

    // Internal Token Response Struct
struct UserTokenResponse: Decodable {
    let accessToken: String
    let refreshToken: String
    let expiresIn: Int
}
