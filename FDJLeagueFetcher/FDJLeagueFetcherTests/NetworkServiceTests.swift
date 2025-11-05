//
//  NetworkServiceTests.swift
//  FDJLeagueFetcher
//
//  Created by Aymen Abbassia on 05/11/2025.
//

import Testing
@testable import FDJLeagueFetcher

@Suite("Network Service Tests")
struct NetworkServiceTests {
    
    @Test("Endpoint URL construction for all leagues")
    func endpointURLConstructionAllLeagues() {
        // Given
        let endpoint = LeaguesEndpoint.allLeagues
        
        // When
        let url = endpoint.url
        
        // Then
        #expect(url != nil)
        #expect(url?.absoluteString == "https://www.thesportsdb.com/api/v1/json/123/all_leagues.php")
    }
    
    @Test("Endpoint URL construction for teams by league")
    func endpointURLConstructionTeamsByLeague() {
        // Given
        let leagueName = "French Ligue 1"
        let endpoint = LeaguesEndpoint.teamsByLeague(leagueName: leagueName)
        
        // When
        let url = endpoint.url
        
        // Then
        #expect(url != nil)
        #expect(url?.absoluteString.contains("search_all_teams.php") == true)
        #expect(url?.absoluteString.contains("l=French%20Ligue%201") == true)
    }
    
    @Test("Endpoint method is GET")
    func endpointMethodIsGet() {
        // Given
        let endpoint = LeaguesEndpoint.allLeagues
        
        // Then
        #expect(endpoint.method == .get)
    }
    
    @Test("Endpoint headers contain Content-Type")
    func endpointHeadersContainContentType() {
        // Given
        let endpoint = LeaguesEndpoint.allLeagues
        
        // Then
        #expect(endpoint.headers?["Content-Type"] == "application/json")
    }
}
