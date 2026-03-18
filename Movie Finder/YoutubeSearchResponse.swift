//
//  YoutubeSearchResponse.swift
//  Movie Finder
//
//  Created by Itamar Hadad on 16/03/2026.
//


//I built it like the response that come back
import Foundation

struct YoutubeSearchResponse: Codable {
    let items: [ItemProperties]?
}

struct ItemProperties: Codable {
    let id: IdProperties?
}

struct IdProperties: Codable {
    let videoId: String?
    
}
