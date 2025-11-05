//
//  LeaguesRepositoryTests.swift
//  FDJLeagueFetcher
//
//  Created by Aymen Abbassia on 05/11/2025.
//

import Testing
@testable import FDJLeagueFetcher

@Suite("Leagues Repository Tests")
struct LeaguesRepositoryTests {
    
    @Test("Fetch all leagues successfully")
    func fetchAllLeaguesSuccess() async throws {
        // Given
        let mockNetworkService = MockNetworkService()
        let repository = LeaguesRepository(networkService: mockNetworkService)
        let mockLeague = League(idLeague: "1", name: "Premier League", sport: "Soccer")
        mockNetworkService.mockLeaguesResponse = LeaguesResponse(leagues: [mockLeague])
        
        // When
        let leagues = try await repository.fetchAllLeagues()
        
        // Then
        #expect(leagues.count == 1)
        #expect(leagues.first?.name == "Premier League")
        #expect(leagues.first?.sport == "Soccer")
    }
    
    @Test("Fetch all leagues fails with error")
    func fetchAllLeaguesFailure() async {
        // Given
        let mockNetworkService = MockNetworkService()
        let repository = LeaguesRepository(networkService: mockNetworkService)
        mockNetworkService.shouldReturnError = true
        mockNetworkService.errorToReturn = .noData
        
        // When/Then
        await #expect(throws: NetworkError.self) {
            try await repository.fetchAllLeagues()
        }
    }
    
    @Test("Fetch teams successfully")
    func fetchTeamsSuccess() async throws {
        // Given
        let mockNetworkService = MockNetworkService()
        let repository = LeaguesRepository(networkService: mockNetworkService)
        let mockTeam = Team(idTeam: "1", name: "PSG", imageURL: nil, league: "Ligue 1")
        mockNetworkService.mockTeamsResponse = TeamsResponse(teams: [mockTeam])
        
        // When
        let teams = try await repository.fetchTeams(for: "Ligue 1")
        
        // Then
        #expect(teams.count == 1)
        #expect(teams.first?.name == "PSG")
    }
    
    @Test("Fetch teams with empty response")
    func fetchTeamsEmptyResponse() async throws {
        // Given
        let mockNetworkService = MockNetworkService()
        let repository = LeaguesRepository(networkService: mockNetworkService)
        mockNetworkService.mockTeamsResponse = TeamsResponse(teams: nil)
        
        // When
        let teams = try await repository.fetchTeams(for: "Unknown League")
        
        // Then
        #expect(teams.count == 0)
    }
}
