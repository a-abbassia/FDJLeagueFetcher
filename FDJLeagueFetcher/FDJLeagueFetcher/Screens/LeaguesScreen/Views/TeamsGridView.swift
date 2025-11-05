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
        GridItem(.flexible(), spacing: Spacing._16),
        GridItem(.flexible(), spacing: Spacing._16)
    ]
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading) {
                Text(String(format: Strings.Teams.headerFormat, leagueName))
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.fdj_blueDark)
                    .cornerRadius(Radius._12)
                    .padding(.horizontal)
                    
                
                LazyVGrid(columns: columns, spacing: Spacing._16) {
                    ForEach(teams, id: \.idTeam) { team in
                        CardView(title: team.name, subtitle: team.league, imageURL: team.imageURL)
                    }
                }
                .padding()
            }
        }
    }
}

#Preview {
    TeamsGridView(teams: [Team(idTeam: UUID().uuidString, name: "PSG", imageURL: "https://r2.thesportsdb.com/images/media/team/badge/ix6q4w1678808069.png", league: "French Ligue 1")], leagueName: "French Ligue 1")
}
