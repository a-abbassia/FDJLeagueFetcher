//
//  NetworkErrors.swift
//  FDJLeagueFetcher
//
//  Created by Aymen Abbassia on 03/11/2025.
//

import Foundation

enum NetworkError: LocalizedError {
    case invalidURL
    case noData
    case decodingError
    case serverError(statusCode: Int)
    case networkFailure(Error)
    case unknown
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return Strings.Error.invalidURL
        case .noData:
            return Strings.Error.noData
        case .decodingError:
            return Strings.Error.decodingError
        case .serverError(let statusCode):
            return String(format: Strings.Error.serverError, statusCode)
        case .networkFailure(let error):
            return String(format: Strings.Error.networkFailure, error.localizedDescription)
        case .unknown:
            return Strings.Error.unknown
        }
    }
}
