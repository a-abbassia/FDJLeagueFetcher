//
//  LeaguesViewModel.swift
//  FDJLeagueFetcher
//
//  Created by Aymen Abbassia on 04/11/2025.
//

import Foundation

@MainActor
final class LeaguesViewModel: ObservableObject {
    @Published var allLeagues: [League] = []
    @Published var teams: [Team] = []
    @Published var searchText: String = ""
    @Published var selectedLeague: League?
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    private let repository: LeaguesRepositoryProtocol
    
    var searchResults: [League] {
        if searchText.isEmpty {
            return []
        } else {
            return allLeagues.filter { league in
                league.name.lowercased().contains(searchText.lowercased())
            }
        }
    }
    
    init(repository: LeaguesRepositoryProtocol = LeaguesRepository()) {
        self.repository = repository
        Task {
            await loadLeagues()
        }
    }
    
    func loadLeagues() async {
        isLoading = true
        errorMessage = nil
        
        do {
            allLeagues = try await repository.fetchAllLeagues()
            isLoading = false
        } catch let error as NetworkError {
            errorMessage = error.errorDescription
            isLoading = false
        } catch {
            errorMessage = "Une erreur inattendue s'est produite."
            isLoading = false
        }
    }
    
    func selectLeague(_ league: League) async {
        selectedLeague = league
        searchText = ""
        isLoading = true
        errorMessage = nil
        
        do {
            let allTeams = try await repository.fetchTeams(for: league.name)
            
            // Tri anti-alphabétique et affichage d'une équipe sur 2
            let sortedTeams = allTeams.sorted { $0.name > $1.name }
            teams = sortedTeams.enumerated().compactMap { index, team in
                index % 2 == 0 ? team : nil
            }
            isLoading = false
        } catch let error as NetworkError {
            errorMessage = error.errorDescription
            isLoading = false
        } catch {
            errorMessage = "Une erreur inattendue s'est produite."
            isLoading = false
        }
    }
    
    func clearSearch() {
        searchText = ""
        selectedLeague = nil
        teams = []
        errorMessage = nil
    }
}
