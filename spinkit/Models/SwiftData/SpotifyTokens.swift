//
//  SpotifyTokens.swift
//  spinkit
//
//  Created by Himanish Work on 09/12/25.
//

import SwiftData

@Model
class SpotifyTokens {
    var savedAccessToken: String?
    var savedRefreshToken: String?
    
    init(savedAccessToken: String?, savedRefreshToken: String?) {
        self.savedAccessToken = savedAccessToken
        self.savedRefreshToken = savedRefreshToken
    }
}
