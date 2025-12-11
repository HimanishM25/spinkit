//
//  SpotifyConstants.swift
//  spinkit
//
//  Created by Himanish Work on 09/12/25.
//

import Foundation

enum SpotifyConstants {
    static let apiBaseURL = "https://api.spotify.com/v1"
    static let accountsBaseURL = "https://accounts.spotify.com"
    
    static var authorizationURL: URL { URL(string: "\(accountsBaseURL)/authorize")! }
    static var tokenURL: URL { URL(string: "\(accountsBaseURL)/api/token")! }
    static var newReleasesURL: URL { URL(string: "\(apiBaseURL)/browse/new-releases")! }
    static var likedTracksURL: URL { URL(string: "\(apiBaseURL)/me/tracks")! }
}
