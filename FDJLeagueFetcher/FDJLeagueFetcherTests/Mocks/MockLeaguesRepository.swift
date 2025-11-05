//
//  MockLeaguesRepository.swift
//  FDJLeagueFetcher
//
//  Created by Aymen Abbassia on 05/11/2025.
//

import Testing
@testable import FDJLeagueFetcher

class MockLeaguesRepository: LeaguesRepositoryProtocol {
    var shouldReturnError = false
    var errorToReturn: Error = NetworkError.unknown
    var mockLeagues: [League] = []
    var mockTeams: [Team] = []
    
    func fetchAllLeagues() async throws -> [League] {
        if shouldReturnError {
            throw errorToReturn
        }
        return mockLeagues
    }
    
    func fetchTeams(for league: String) async throws -> [Team] {
        if shouldReturnError {
            throw errorToReturn
        }
        return mockTeams
    }
}
