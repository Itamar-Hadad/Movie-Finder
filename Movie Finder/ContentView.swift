//
//  ContentView.swift
//  Movie Finder
//
//  Created by Itamar Hadad on 03/03/2026.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView{
            Tab(Constants.homeString, systemImage: Constants.homeIconString){
                HomeView()
            }
            Tab(Constants.upcomingString, systemImage: Constants.upcomingIconString){
                UpcomingView()
            }
            Tab(Constants.downloadString, systemImage: Constants.downloadIconString){
                Text(Constants.downloadString)
            }
//            Tab("Search", systemImage: "magnifyingglass"){
//                Text("Search")
//            }
            Tab(role: .search){
                Text(Constants.searchString)
            }
        }
        //testing
//        .onAppear{ //run the code that the view is on screen
//            if let config = APIConfig.shared { //check if there is a value or nil
//                print(config.tmdbAPIKey)
//                print(config.tmdbBaseURL)
//            }
//        }
    }
}

#Preview {
    ContentView()
}
