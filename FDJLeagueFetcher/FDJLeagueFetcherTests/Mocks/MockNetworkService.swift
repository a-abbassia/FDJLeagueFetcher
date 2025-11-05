//
//  MockNetworkService.swift
//  FDJLeagueFetcher
//
//  Created by Aymen Abbassia on 05/11/2025.
//

import Testing
@testable import FDJLeagueFetcher

class MockNetworkService: NetworkServiceProtocol {
    var shouldReturnError = false
    var errorToReturn: NetworkError = .unknown
    var mockLeaguesResponse: LeaguesResponse?
    var mockTeamsResponse: TeamsResponse?
    
    func request<T: Decodable>(endpoint: Endpoint) async throws -> T {
        if shouldReturnError {
            throw errorToReturn
        }
        
        if T.self == LeaguesResponse.self {
            guard let response = mockLeaguesResponse as? T else {
                throw NetworkError.noData
            }
            return response
        }
        
        if T.self == TeamsResponse.self {
            guard let response = mockTeamsResponse as? T else {
                throw NetworkError.noData
            }
            return response
        }
        
        throw NetworkError.unknown
    }
}
