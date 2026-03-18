//
//  APIconfig.swift
//  Movie Finder
//
//  Created by Itamar Hadad on 08/03/2026.
//

import Foundation

struct APIConfig: Decodable {
    let tmdbBaseURL: String
    let tmdbAPIKey: String
    let youtubeBaseURL: String
    let youtubeAPIKey: String
    let youtubeSearchURL: String
    
    //create singleton
    static let shared: APIConfig? = {
        do {
            return try loadConfig()
        }catch {
            print("Failed to load API config: \(error.localizedDescription)")
            return nil
        }
        
    }()
    
    private static func loadConfig() throws -> APIConfig{
        //guard using for checking if its fail stop the code
        //bundle.main is the place that have all the files of the app
        //search the file APIconfig.json
        //guard using for checking if its fail stop the code, in other words if we found the file continue else throw error
        guard let url = Bundle.main.url(forResource: "APIconfig", withExtension: "json") else {
            throw APIConfigError.fileNotFound
        }
        
        do {
            //read the file 
            let data = try Data(contentsOf: url)
            return try JSONDecoder().decode(APIConfig.self, from: data)
        } catch let error as DecodingError {
            throw APIConfigError.decodingFailed(underlyingError: error)
        } catch {
            throw APIConfigError.dataLoadingFailed(underlyingError: error)
        }
    }
}
