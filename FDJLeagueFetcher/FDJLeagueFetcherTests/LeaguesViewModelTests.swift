//
//  LeagueViewModelTests.swift
//  FDJLeagueFetcher
//
//  Created by Aymen Abbassia on 05/11/2025.
//

import Testing
@testable import FDJLeagueFetcher

@Suite("Leagues ViewModel Tests")
@MainActor
struct LeagueViewModelTests {
    
    @Test("Initial state is correct")
    func initialState() {
        // Given
        let mockRepository = MockLeaguesRepository()
        let viewModel = LeaguesViewModel(repository: mockRepository)
        
        // Then
        #expect(viewModel.allLeagues.isEmpty)
        #expect(viewModel.teams.isEmpty)
        #expect(viewModel.searchText == "")
        #expect(viewModel.selectedLeague == nil)
        #expect(viewModel.errorMessage == nil)
    }
    
    @Test("Load leagues successfully")
    func loadLeaguesSuccess() async {
        // Given
        let mockRepository = MockLeaguesRepository()
        let mockLeagues = [
            League(idLeague: "1", name: "Premier League", sport: "Soccer"),
            League(idLeague: "2", name: "La Liga", sport: "Soccer")
        ]
        mockRepository.mockLeagues = mockLeagues
        let viewModel = LeaguesViewModel(repository: mockRepository)
        
        // When
        await viewModel.loadLeagues()
        
        // Then
        #expect(viewModel.allLeagues.count == 2)
        #expect(viewModel.isLoading == false)
        #expect(viewModel.errorMessage == nil)
    }
    
    @Test("Load leagues fails with error")
    func loadLeaguesFailure() async {
        // Given
        let mockRepository = MockLeaguesRepository()
        mockRepository.shouldReturnError = true
        mockRepository.errorToReturn = NetworkError.serverError(statusCode: 500)
        let viewModel = LeaguesViewModel(repository: mockRepository)
        
        // When
        await viewModel.loadLeagues()
        
        // Then
        #expect(viewModel.allLeagues.isEmpty)
        #expect(viewModel.isLoading == false)
        #expect(viewModel.errorMessage != nil)
    }
    
    @Test("Search results are empty with empty query")
    func searchResultsEmptyQuery() {
        // Given
        let mockRepository = MockLeaguesRepository()
        let viewModel = LeaguesViewModel(repository: mockRepository)
        viewModel.allLeagues = [
            League(idLeague: "1", name: "Premier League", sport: "Soccer"),
            League(idLeague: "2", name: "La Liga", sport: "Soccer")
        ]
        viewModel.searchText = ""
        
        // Then
        #expect(viewModel.searchResults.isEmpty)
    }
    
    @Test("Search results filter correctly")
    func searchResultsWithQuery() {
        // Given
        let mockRepository = MockLeaguesRepository()
        let viewModel = LeaguesViewModel(repository: mockRepository)
        viewModel.allLeagues = [
            League(idLeague: "1", name: "Premier League", sport: "Soccer"),
            League(idLeague: "2", name: "La Liga", sport: "Soccer"),
            League(idLeague: "3", name: "Bundesliga", sport: "Soccer")
        ]
        viewModel.searchText = "liga"
        
        // Then
        #expect(viewModel.searchResults.count == 2)
        #expect(viewModel.searchResults.contains(where: { $0.name == "La Liga" }))
        #expect(viewModel.searchResults.contains(where: { $0.name == "Bundesliga" }))
    }
    
    @Test("Search is case insensitive")
    func searchResultsCaseInsensitive() {
        // Given
        let mockRepository = MockLeaguesRepository()
        let viewModel = LeaguesViewModel(repository: mockRepository)
        viewModel.allLeagues = [
            League(idLeague: "1", name: "Premier League", sport: "Soccer")
        ]
        viewModel.searchText = "PREMIER"
        
        // Then
        #expect(viewModel.searchResults.count == 1)
    }
    
    @Test("Select league successfully")
    func selectLeagueSuccess() async {
        // Given
        let mockRepository = MockLeaguesRepository()
        let league = League(idLeague: "1", name: "Ligue 1", sport: "Soccer")
        let mockTeams = [
            Team(idTeam: "1", name: "Toulouse", imageURL: nil, league: "Ligue 1"),
            Team(idTeam: "2", name: "PSG", imageURL: nil, league: "Ligue 1"),
            Team(idTeam: "3", name: "Nice", imageURL: nil, league: "Ligue 1"),
            Team(idTeam: "4", name: "Lyon", imageURL: nil, league: "Ligue 1")
        ]
        mockRepository.mockTeams = mockTeams
        let viewModel = LeaguesViewModel(repository: mockRepository)
        
        // When
        await viewModel.selectLeague(league)
        
        // Then
        #expect(viewModel.selectedLeague?.name == "Ligue 1")
        #expect(viewModel.teams.count == 2) // 1 équipe sur 2
        #expect(viewModel.isLoading == false)
        #expect(viewModel.errorMessage == nil)
    }
    
    @Test("Teams are sorted anti-alphabetically")
    func selectLeagueAntiAlphabeticalSorting() async {
        // Given
        let mockRepository = MockLeaguesRepository()
        let league = League(idLeague: "1", name: "Test League", sport: "Soccer")
        let mockTeams = [
            Team(idTeam: "1", name: "Arsenal", imageURL: nil, league: nil),
            Team(idTeam: "2", name: "Chelsea", imageURL: nil, league: nil),
            Team(idTeam: "3", name: "Barcelona", imageURL: nil, league: nil)
        ]
        mockRepository.mockTeams = mockTeams
        let viewModel = LeaguesViewModel(repository: mockRepository)
        
        // When
        await viewModel.selectLeague(league)
        
        // Then
        // Tri anti-alphabétique: Chelsea, Barcelona, Arsenal
        // 1 équipe sur 2: Chelsea, Arsenal
        #expect(viewModel.teams.count == 2)
        #expect(viewModel.teams[0].name == "Chelsea")
        #expect(viewModel.teams[1].name == "Arsenal")
    }
    
    @Test("Select league fails with error")
    func selectLeagueFailure() async {
        // Given
        let mockRepository = MockLeaguesRepository()
        let league = League(idLeague: "1", name: "Test", sport: "Soccer")
        mockRepository.shouldReturnError = true
        mockRepository.errorToReturn = NetworkError.noData
        let viewModel = LeaguesViewModel(repository: mockRepository)
        
        // When
        await viewModel.selectLeague(league)
        
        // Then
        #expect(viewModel.teams.isEmpty)
        #expect(viewModel.isLoading == false)
        #expect(viewModel.errorMessage != nil)
    }
    
    @Test("Clear search resets state")
    func clearSearch() {
        // Given
        let mockRepository = MockLeaguesRepository()
        let viewModel = LeaguesViewModel(repository: mockRepository)
        viewModel.searchText = "test"
        viewModel.selectedLeague = League(idLeague: "1", name: "Test", sport: "Soccer")
        viewModel.teams = [Team(idTeam: "1", name: "Team", imageURL: nil, league: nil)]
        viewModel.errorMessage = "Error"
        
        // When
        viewModel.clearSearch()
        
        // Then
        #expect(viewModel.searchText == "")
        #expect(viewModel.selectedLeague == nil)
        #expect(viewModel.teams.isEmpty)
        #expect(viewModel.errorMessage == nil)
    }
}
