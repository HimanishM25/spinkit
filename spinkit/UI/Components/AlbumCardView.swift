//
//  AlbumCardView.swift
//  spinkit
//
//  Created by Himanish Work on 09/12/25.
//

import SwiftUI

struct AlbumCardView: View {
    let album: Album
    
    var body: some View {
        VStack(alignment: .leading) {
            AsyncImage(url: URL(string: album.images.first?.url ?? "")) { image in
                image.resizable()
                    .aspectRatio(1.0, contentMode: .fit)
                    .cornerRadius(8)
            } placeholder: {
                Rectangle().fill(Color.gray.opacity(0.3))
                    .aspectRatio(1.0, contentMode: .fit)
                    .cornerRadius(8)
            }
            
            Text(album.name).font(.headline).lineLimit(1)
            Text(album.artists.first?.name ?? "Unknown").font(.subheadline)
                .foregroundStyle(.secondary).lineLimit(1)
        }
    }
}
