//
//  Constant.swift
//  Movie Finder
//
//  Created by Itamar Hadad on 03/03/2026.
//

import Foundation
import SwiftUI

struct Constants{
    
    
    //text constants
    static let homeString = "Home"
    static let upcomingString = "Upcoming"
    static let downloadString = "Download"
    static let searchString = "Search"
    static let playString = "Play"
    static let trendingmoviesString = "Trending Movies"
    static let trendingTVString = "Trending TV"
    static let topRatedMovieString = "Top Rated Movies"
    static let topRatedTVString = "Top Rated TV"
    
    
    
    //image constants
    static let homeIconString = "house"
    static let upcomingIconString = "play.circle"
    static let downloadIconString = "arrow.down.to.line"
    
    
  
    static let testTitleURL = "https://image.tmdb.org/t/p/w500/nnl6OWkyPpuMm595hmAxNW3rZFn.jpg"
    static let testTitleURL2 = "https://image.tmdb.org/t/p/w500/d5iIlFn5s0ImszYzBPb8JPIfbXD.jpg"
    static let testTitleURL3 = "https://image.tmdb.org/t/p/w500/qJ2tW6WMUDux911r6m7haRef0WH.jpg"
    
    static let posterURLStart = "https://image.tmdb.org/t/p/w500"
    
    
    // This function adds the full poster URL to each Title object in the array.
    // The TMDB API usually returns only the poster path (for example: "/abc123.jpg").
    // To display the image, we need the full URL, so we combine the base poster URL
    // (Constants.posterURLStart) with the posterPath.
    //
    // `static` means the function belongs to the Constants type itself,
    // so we can call it like: Constants.addPosterURL(to: &titles)
    //
    // `to` is the external parameter name. It makes the function call read more
    // naturally, like a sentence: "add poster URL to titles".
    //
    // `inout` allows the function to modify the original array directly.
    // Because of this, we must pass the array with `&` when calling the function.
    //
    // We loop through the array using `indices` (index in array) so we can update each element
    // inside the array. If a Title has a posterPath, we prepend the base URL
    // to create the full image URL.
    static func addPosterPath(to titles: inout[Title]){
        for index in titles.indices{
            if let path = titles[index].posterPath{
                titles[index].posterPath = Constants.posterURLStart + path
            }
        }
        
    }
    
}


enum YoutubeURLStrings: String {
    case trailer = "trailer"
    case queryShorten = "q"
    case space = " "
    case key = "key"
}

// I extention the text type
extension Text{
    func ghostButton() -> some View { //the function return view (return modifiers)
        self //the text that we call the function for
            .frame(width: 100, height: 50)
            .foregroundStyle(.buttonText)
            .bold()
            .background{
                RoundedRectangle(cornerRadius: 20, style: .continuous).stroke(.buttonBorder,lineWidth: 3)
                    
            }
    }

}
