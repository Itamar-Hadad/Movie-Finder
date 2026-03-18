//
//  Errors.swift
//  Movie Finder
//
//  Created by Itamar Hadad on 08/03/2026.
//

import Foundation

// This enum conforms to two protocols:
//
// Error → allows this type to be used as a Swift error (can be thrown and caught with throw / catch)
//
// LocalizedError → allows providing a user-friendly error message through the
// errorDescription property, which can be displayed to the user

enum APIConfigError: Error, LocalizedError {
    case fileNotFound
    case dataLoadingFailed(underlyingError: Error)
    case decodingFailed(underlyingError: Error)
    
    //part of localizederror protocol to return error message
    var errorDescription: String? {
        switch self {
        case .fileNotFound:
            return "API configuration file not found."
        case .dataLoadingFailed(underlyingError: let error):
            return "Failed to load data from API configuration file: \(error.localizedDescription)."
        case let .decodingFailed(underlyingError: error):
            return "Failed to decode API configuration: \(error.localizedDescription)."
        }
    }
}

enum NetworkError: Error, LocalizedError {
    //for wrong website address, server error and response that doesnt match the expected format
    case badURLResponse(underliyngError: Error)
    case missingConfig
    case urlBuildFailed
    
    var errorDescription: String? {
        switch self {
        case .badURLResponse(underliyngError: let error):
            return "Failed to parse URL response: \(error.localizedDescription)."
        case .missingConfig:
            return "API configuration is missing."
        case .urlBuildFailed:
            return "Failed to built URL."
        }
    }

}
