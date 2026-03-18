//
//  ViewModel.swift
//  Movie Finder
//
//  Created by Itamar Hadad on 15/03/2026.
//

import Foundation
// @Observable macro allows this view model to automatically notify the UI of any data changes
// @Observable means that SwiftUI can watch this object for changes.
// When one of its properties changes, SwiftUI automatically updates the UI.
//
// We usually use a class for a ViewModel because it keeps one shared instance
// of the data (reference type). The views can observe this object and update
// when the data changes.
@Observable
class ViewModel {
    enum FetchStatus {
        case notStarted
        case fetching
        case success
        case failed(underlyingError: Error)
    }
    
    //private(set) ensures that only the viewModel can update home status. other parts of the app only read its value
    //initialize with not started
    private(set) var homeStatus: FetchStatus = .notStarted
    private(set) var videoIdStatus: FetchStatus = .notStarted
    private(set) var upcomingStatus: FetchStatus = .notStarted
    
    //actually private isn't require here but since no other file needs access to datafetcher when we call struct and other files we're only presented with relevant options
    private let dataFetcher = DataFetcher()
    
    var trendingMovies: [Title] = []
    var trendingTV: [Title] = []
    var topRatedMovies: [Title] = []
    var topRatedTV: [Title] = []
    var upcomingMovies: [Title] = []
    var heroTitle = Title.previewTitles[0]
    var videoId = ""
    
    func getTitle() async{
        homeStatus = .fetching
        
        if trendingMovies.isEmpty{
            do{
                async let tMovies = dataFetcher.fetchTitles(for: "movie", by: "trending")
                async let tTV = dataFetcher.fetchTitles(for: "tv", by: "trending")
                async let tRMovies = dataFetcher.fetchTitles(for: "movie", by: "top_rated")
                async let tRTV = dataFetcher.fetchTitles(for: "tv", by: "top_rated")
                
                trendingMovies = try await tMovies
                trendingTV = try await tTV
                topRatedMovies = try await tRMovies
                topRatedTV = try await tRTV
                
                if let title = trendingMovies.randomElement(){
                    heroTitle = title
                }
                homeStatus = .success
                
            } catch {
                print(error)
                homeStatus = .failed(underlyingError: error)
            }
        } else {
            homeStatus = .success
        }
        
    }
    
    func getVideoId(for title: String) async {
        videoIdStatus = .fetching
        
        do{
            videoId = try await dataFetcher.fetchVideoId(for: title)
            videoIdStatus = .success
        } catch {
           print(error)
            videoIdStatus = .failed(underlyingError: error)
        }
        
    }
    
    
    func getUpcomingMovies() async {
        upcomingStatus = .fetching
        
        do {
            upcomingMovies = try await dataFetcher.fetchTitles(for: "movie", by: "upcoming")
            upcomingStatus = .success
        } catch {
            print(error)
            upcomingStatus = .failed(underlyingError: error)
        }
        
    }
        
}


