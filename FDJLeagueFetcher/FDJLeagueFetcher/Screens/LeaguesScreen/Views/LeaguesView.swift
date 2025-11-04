//
//  LeaguesView.swift
//  FDJLeagueFetcher
//
//  Created by Aymen Abbassia on 04/11/2025.
//

import SwiftUI

struct LeaguesView: View {
    @StateObject private var viewModel = LeaguesViewModel()
    
    var body: some View {
        NavigationStack {
            ZStack {
                if viewModel.isLoading {
                    VStack {
                        Spacer()
                        ProgressView("Chargement...")
                            .scaleEffect(1.5)
                        Spacer()
                    }
                } else if let error = viewModel.errorMessage {
                    VStack {
                        Spacer()
                        ErrorView(message: error) {
                            Task {
                                if viewModel.selectedLeague != nil {
                                    await viewModel.selectLeague(viewModel.selectedLeague!)
                                } else {
                                    await viewModel.loadLeagues()
                                }
                            }
                        }
                        Spacer()
                    }
                } else if !viewModel.teams.isEmpty {
                    // Grid des équipes
                    TeamsGridView(teams: viewModel.teams, leagueName: viewModel.selectedLeague?.name ?? "")
                } else {
                    VStack {
                        Spacer()
                        VStack(spacing: 16) {
                            Image(systemName: "sportscourt")
                                .font(.system(size: 80))
                                .foregroundColor(.gray)
                            Text("Aucune équipe affichée")
                                .font(.title2)
                                .foregroundColor(.gray)
                            Text("Recherchez et sélectionnez une ligue")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        Spacer()
                    }
                }
            }
            .navigationTitle("Paris Sportifs")
            .navigationBarTitleDisplayMode(.large)
            .searchable(
                text: $viewModel.searchText,
                placement: .navigationBarDrawer(displayMode: .always),
                prompt: "Rechercher une ligue..."
            ) {
                ForEach(viewModel.searchResults, id: \.idLeague) { league in
                    Button(action: {
                        Task {
                            await viewModel.selectLeague(league)
                        }
                    }) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(league.name)
                                .font(.headline)
                            Text(league.sport)
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                    }
                }
            }
//            .toolbar {
//                if viewModel.selectedLeague != nil || !viewModel.searchText.isEmpty {
//                    ToolbarItem(placement: .navigationBarTrailing) {
//                        Button("Annuler") {
//                            viewModel.clearSearch()
//                        }
//                    }
//                }
//            }
        }
    }
}

#Preview {
    LeaguesView()
}
