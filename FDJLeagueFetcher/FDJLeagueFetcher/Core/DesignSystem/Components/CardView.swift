//
//  TeamCardView.swift
//  FDJLeagueFetcher
//
//  Created by Aymen Abbassia on 04/11/2025.
//

import SwiftUI

struct CardView: View {
    let title: String?
    let subtitle: String?
    let imageURL: String?
    
    var body: some View {
        VStack(spacing: Spacing._12) {
            // Badge de l'équipe
            AsyncImage(url: URL(string: imageURL ?? "")) { phase in
                switch phase {
                case .empty:
                    ProgressView()
                        .frame(width: FrameSize._80, height: FrameSize._80)
                case .success(let image):
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: FrameSize._80, height: FrameSize._80)
                case .failure:
                    Image(systemName: Icons.Leagues.shieldFill)
                        .font(.system(size: 50))
                        .foregroundColor(Color.fdj_lightGray)
                        .frame(width: FrameSize._80, height: FrameSize._80)
                @unknown default:
                    EmptyView()
                }
            }
            
            VStack(spacing: Spacing._4) {
                if let title = title {
                    Text(title)
                        .font(.headline)
                        .multilineTextAlignment(.center)
                        .lineLimit(1)
                }
                
                if let subtitle = subtitle {
                    Text(subtitle)
                        .font(.caption)
                        .foregroundColor(Color.fdj_darkGray)
                        .lineLimit(1)
                }
            }
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(Color.fdj_blueLight.opacity(0.3))
        .cornerRadius(Radius._12)
    }
}

#Preview {
    CardView(title: "PSG", subtitle: "French Ligue 1", imageURL: "https://r2.thesportsdb.com/images/media/team/badge/ix6q4w1678808069.png")
}
