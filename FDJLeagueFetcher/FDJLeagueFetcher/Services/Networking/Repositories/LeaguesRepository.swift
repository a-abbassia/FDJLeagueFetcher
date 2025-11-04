//
//  LeagueRepository.swift
//  FDJLeagueFetcher
//
//  Created by Aymen Abbassia on 04/11/2025.
//

// MARK: - Repository Protocol
protocol LeaguesRepositoryProtocol {
    func fetchAllLeagues() async throws -> [League]
    func fetchTeams(for league: String) async throws -> [Team]
}

// MARK: - Repository Implementation
class LeaguesRepository: LeaguesRepositoryProtocol {
    private let networkService: NetworkServiceProtocol
    
    init(networkService: NetworkServiceProtocol = NetworkService.shared) {
        self.networkService = networkService
    }
    
    func fetchAllLeagues() async throws -> [League] {
        let response: LeaguesResponse = try await networkService.request(
            endpoint: LeaguesEndpoint.allLeagues
        )
        return response.leagues
    }
    
    func fetchTeams(for league: String) async throws -> [Team] {
        let response: TeamsResponse = try await networkService.request(
            endpoint: LeaguesEndpoint.teamsByLeague(leagueName: league)
        )
        return response.teams ?? []
    }
}
