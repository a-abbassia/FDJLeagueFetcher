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
                        ProgressView(Strings.Loading.message)
                            .scaleEffect(1.5)
                        Spacer()
                    }
                } else if let error = viewModel.errorMessage {
                    errorView(errorMessage: error)
                } else if !viewModel.teams.isEmpty {
                    // Grid des équipes
                    TeamsGridView(teams: viewModel.teams, leagueName: viewModel.selectedLeague?.name ?? "")
                } else {
                    emptyView
                }
            }
            .navigationTitle(Strings.Navigation.title)
            .navigationBarTitleDisplayMode(.large)
            .searchable(
                text: $viewModel.searchText,
                placement: .navigationBarDrawer(displayMode: .always),
                prompt: Strings.Search.placeholder
            ) {
                ligueListView
            }
            .onViewDidLoad(perform: fetchLeagues)
//            .toolbar {
//                if viewModel.selectedLeague != nil || !viewModel.searchText.isEmpty {
//                    ToolbarItem(placement: .navigationBarTrailing) {
//                        Button(Strings.Navigation.cancel) {
//                            viewModel.clearSearch()
//                        }
//                    }
//                }
//            }
        }
    }
    
    private func fetchLeagues() {
        Task { [weak viewModel] in
            await viewModel?.loadLeagues()
        }
    }
    
    @ViewBuilder
    private func errorView(errorMessage: String) -> some View {
        VStack {
            Spacer()
            ErrorView(message: errorMessage) {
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
    }
    
    private var emptyView: some View {
        VStack {
            Spacer()
            VStack(spacing: Spacing._16) {
                Image(systemName: Icons.Leagues.sportsCourt)
                    .font(.system(size: FrameSize._80))
                    .foregroundColor(Color.fdj_darkGray)
                Text(Strings.Empty.title)
                    .font(.title2)
                    .foregroundColor(Color.fdj_darkGray)
                Text(Strings.Empty.subtitle)
                    .font(.subheadline)
                    .foregroundColor(Color.fdj_darkGray)
            }
            Spacer()
        }
    }
    
    private var ligueListView: some View {
        ForEach(viewModel.searchResults, id: \.idLeague) { league in
            Button(action: {
                Task {
                    await viewModel.selectLeague(league)
                }
            }) {
                VStack(alignment: .leading, spacing: Spacing._4) {
                    Text(league.name)
                        .font(.headline)
                    Text(league.sport)
                        .font(.subheadline)
                        .foregroundColor(Color.fdj_darkGray)
                }
            }
        }
    }
}

#Preview {
    LeaguesView()
}
