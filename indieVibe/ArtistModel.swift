//
//  ArtistModel.swift
//  indieVibe
//
//  Created by Angela on 4/3/25.
//

import Foundation

struct ArtistImage: Identifiable {
    let id = UUID()
    let imageName: String
    let caption: String
}

struct Store {
    let topArtistsImages: [ArtistImage] = [
        ArtistImage(imageName: "defaultArtistImage", caption: "Artist 1"),
        ArtistImage(imageName: "dancerPinkImg", caption: "Artist 2"),
        ArtistImage(imageName: "defaultArtistImage", caption: "Artist 3"),
        ArtistImage(imageName: "defaultArtistImage", caption: "Artist 4"),
        ArtistImage(imageName: "defaultArtistImage", caption: "Artist 5"),
        ArtistImage(imageName: "defaultArtistImage", caption: "Artist 6"),
        ArtistImage(imageName: "defaultArtistImage", caption: "Artist 7"),
        ArtistImage(imageName: "defaultArtistImage", caption: "Artist 8")
    ]
}
