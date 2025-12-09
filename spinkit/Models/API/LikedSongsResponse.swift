//
//  LikedSongsResponse.swift
//  spinkit
//
//  Created by Himanish Work on 09/12/25.
//

import Foundation

struct LikedTracksResponse: Decodable {
    let items: [LikedTrack]
}

struct LikedTrack: Decodable, Identifiable {
    let addedAt: String
    let track: Track
    var id: String { track.id }
}

struct Track: Decodable, Identifiable {
    let id: String
    let name: String
    let artists: [Artist]
    let album: TrackAlbum
}

struct TrackAlbum: Decodable, Identifiable {
    let id: String
    let name: String
    let images: [Image]
}
