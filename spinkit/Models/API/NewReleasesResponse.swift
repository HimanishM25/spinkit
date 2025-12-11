//
//  NewReleases.swift
//  spinkit
//
//  Created by Himanish Work on 09/12/25.
//

import Foundation

struct Artist: Decodable, Identifiable {
    let id: String
    let name: String
}

struct Image: Decodable {
    let url: String
    let height: Int?
    let width: Int?
}

struct Album: Decodable, Identifiable {
    let id: String
    let name: String
    let artists: [Artist]
    let images: [Image]
    let albumType: String
    let releaseDate: String
    let totalTracks: Int
    let externalURLs: ExternalURLs?
}

struct ExternalURLs: Decodable {
    let spotify: String
}

struct AlbumResponse: Decodable {
    let items: [Album]
}

struct NewReleasesResponse: Decodable {
    let albums: AlbumResponse
}
