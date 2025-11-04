//
//  Team.swift
//  FDJLeagueFetcher
//
//  Created by Aymen Abbassia on 03/11/2025.
//

struct Team: Decodable {
    let idTeam: String
    let team: String
    let image: String?
    let league: String?
    
    private enum CodingKeys: String, CodingKey {
        case idTeam = "idTeam"
        case team = "strTeam"
        case image = "strBadge"
        case league = "strLeague"
    }
}

struct TeamResponse: Decodable {
    let teams: [Team]
}
