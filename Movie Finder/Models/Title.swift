//
//  Title.swift
//  Movie Finder
//
//  Created by Itamar Hadad on 06/03/2026.
//

import Foundation

struct TMDBAPIObject: Decodable {
    var results: [Title] = []
}


// Decodable, Identifiable Two protocols:
// Decodable → allows this struct to be created from JSON data (for example data coming from an API)
// Identifiable → gives each object a unique id so SwiftUI can track items in lists like ForEach
// Hashable → allows the object to be used in collections that require hashing, and also allows SwiftUI to uniquely compare items.
struct Title: Decodable, Identifiable, Hashable{
    
    var id: Int?
    var title: String? //? mean that maybe that it will not have a a value
    var name: String?
    var overview: String?
    var posterPath: String?
    
    
    //array of sample data
    static var previewTitles = [
        Title(id: 1, title: "BeetleJuice", name: "BeetleJuice", overview: "A movie about BeetleJuice", posterPath: Constants.testTitleURL),
        Title(id: 2, title: "Pulp Fiction", name: "Pulp Fiction", overview: "A movie about Pulp Fiction", posterPath: Constants.testTitleURL2),
        Title(id: 3, title: "The Dark Knight", name: "The Dark Knight", overview: "A movie about The Dark Knight", posterPath: Constants.testTitleURL3)
    ]
    
}
