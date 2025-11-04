//
//  TeamCardView.swift
//  FDJLeagueFetcher
//
//  Created by Aymen Abbassia on 04/11/2025.
//

import SwiftUI

struct TeamCardView: View {
    let team: Team
    
    var body: some View {
        VStack(spacing: 12) {
            // Badge de l'équipe
            AsyncImage(url: URL(string: team.image ?? "")) { phase in
                switch phase {
                case .empty:
                    ProgressView()
                        .frame(width: 80, height: 80)
                case .success(let image):
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 80, height: 80)
                case .failure:
                    Image(systemName: "shield.fill")
                        .font(.system(size: 50))
                        .foregroundColor(.gray)
                        .frame(width: 80, height: 80)
                @unknown default:
                    EmptyView()
                }
            }
            
            VStack(spacing: 4) {
                Text(team.name)
                    .font(.headline)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
                
                if let league = team.league {
                    Text(league)
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .lineLimit(1)
                }
            }
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

#Preview {
    TeamCardView(team: Team(idTeam: UUID().uuidString, name: "PSG", image: "https://r2.thesportsdb.com/images/media/team/badge/ix6q4w1678808069.png", league: "French Ligue 1"))
}
