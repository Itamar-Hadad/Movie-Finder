//
//  DataFetcher.swift
//  Movie Finder
//
//  Created by Itamar Hadad on 08/03/2026.
//

import Foundation

struct DataFetcher{
    //global variable
    let tmdbBaseURL = APIConfig.shared?.tmdbBaseURL
    let tmdbAPIKey = APIConfig.shared?.tmdbAPIKey
    let youtubeSearchURL = APIConfig.shared?.youtubeSearchURL
    let youtubeAPIKey = APIConfig.shared?.youtubeAPIKey
    
    
    //https://api.themoviedb.org/3/trending/movie/day?api_key=YOUR_API_KEY
    //https://api.themoviedb.org/3/movie/top_rated?api_key=YOUR_API_KEY
    //https://api.themoviedb.org/3/movie/upcoming?api_key=YOUR_API_KEY
    // the for is external name for the parameter
    //async that the function dosent run on the main thread
    func fetchTitles(for media: String, by type: String) async throws -> [Title] {
    
       let fetchTitlesURL = try buildURL(media: media, type: type)
        guard let fetchTitlesURL = fetchTitlesURL else {
            throw NetworkError.urlBuildFailed
        }
        
        print(fetchTitlesURL)
        
        var titles = try await fetchAndDecode(url: fetchTitlesURL, type: TMDBAPIObject.self).results
        
        
        Constants.addPosterPath(to: &titles) //& means that can change the array
        return titles
        
        
    }
    
    
    //function that get a movie name and return video id
    func fetchVideoId(for title: String) async throws -> String {
        guard let baseSearchURL = youtubeSearchURL else {
            throw NetworkError.missingConfig
        }
        guard let searchApiKey = youtubeAPIKey else {
            throw NetworkError.missingConfig
        }
        
        let trailerSearch = title + YoutubeURLStrings.space.rawValue + YoutubeURLStrings.trailer.rawValue
        
        //build the URL and add a params
        guard let fetchVideoURL = URL(string: baseSearchURL)?.appending(queryItems: [
            URLQueryItem(name: YoutubeURLStrings.queryShorten.rawValue, value: trailerSearch),
            URLQueryItem(name: YoutubeURLStrings.key.rawValue, value: searchApiKey)
        ]) else {
            throw NetworkError.urlBuildFailed
        }
        
        print(fetchVideoURL)
        
        return try await fetchAndDecode(url: fetchVideoURL, type: YoutubeSearchResponse.self).items?.first?.id?.videoId ?? ""
        
    }
    
    // Generic network function that fetches data from a URL and decodes it into a Swift object.
    // <T: Decodable> means the function can work with any type that conforms to Decodable.
    // The 'type' parameter tells the function which model to decode the JSON into.
    // The function returns an object of that type.
    func fetchAndDecode<T: Decodable>(url: URL, type: T.Type) async throws -> T {
        // Sends an HTTP GET request to the server using URLSession.
        // `await` waits asynchronously for the server response.
        // `try` is required because the request may fail (e.g., no internet, timeout, bad URL).
        // The call returns two values:
        // - data: the JSON data returned from the server
        // - urlResponse: metadata about the response (such as the HTTP status code).
        let(data, urlResponse) = try await URLSession.shared.data(from: url)
        
        //checking if we gen an answer or not
        guard let response = urlResponse as? HTTPURLResponse, response.statusCode == 200 else {
            //NS is fot the nextstep error its objective c class used reprsent errors in Apple's framework.
            throw NetworkError.badURLResponse(underliyngError: NSError(
                domain: "DataFetcher", //where the error is comming from
                code: (urlResponse as? HTTPURLResponse)?.statusCode ?? -1, //what status we got from the url
                userInfo: [NSLocalizedDescriptionKey: "Invalid HTTP Response"])) //addition error message
        }
        
        //create a decoder that translate from json to swift object
        let decoder = JSONDecoder()
        // The API returns JSON keys in snake_case (e.g., release_date, poster_path, vote_average).
        // In Swift we usually use camelCase for property names (releaseDate, posterPath, voteAverage).
        // This setting tells JSONDecoder to automatically convert snake_case keys from the API
        // into camelCase property names in our Swift structs during decoding.
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        
        return try decoder.decode(type, from: data)
        
    }
    
    private func buildURL(media: String, type: String) throws -> URL? {
        guard let baseURL = tmdbBaseURL else {
            throw NetworkError.missingConfig
        }
        guard let apiKey = tmdbAPIKey else {
            throw NetworkError.missingConfig
        }
        
        var path: String
        if type == "trending" {
            path = "3/\(type)/\(media)/day"
        } else if type == "top_rated" || type == "upcoming" {
            path = "3/\(media)/\(type)"
        } else {
            throw NetworkError.urlBuildFailed
        }
        
        //create the url
        guard let url = URL(string: baseURL)?
            .appending(path: path)
            .appending(queryItems: [
                URLQueryItem(name: "api_key", value: apiKey)
            ]) else {
            throw NetworkError.urlBuildFailed
        }
        return url
    }
    
}

