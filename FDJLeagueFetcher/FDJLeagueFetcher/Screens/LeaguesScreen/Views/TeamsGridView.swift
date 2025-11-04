//
//  TeamsGridView.swift
//  FDJLeagueFetcher
//
//  Created by Aymen Abbassia on 04/11/2025.
//

import SwiftUI

struct TeamsGridView: View {
    let teams: [Team]
    let leagueName: String
    
    let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                Text("Équipes de \(leagueName)")
                    .font(.headline)
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color(.systemGray6))
                
                LazyVGrid(columns: columns, spacing: 16) {
                    ForEach(teams, id: \.idTeam) { team in
                        TeamCardView(team: team)
                    }
                }
                .padding()
            }
        }
    }
}

#Preview {
    TeamsGridView(teams: [Team(idTeam: UUID().uuidString, name: "PSG", image: "https://r2.thesportsdb.com/images/media/team/badge/ix6q4w1678808069.png", league: "French Ligue 1")], leagueName: "French Ligue 1")
}
