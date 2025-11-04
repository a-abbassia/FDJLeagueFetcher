//
//  Team.swift
//  FDJLeagueFetcher
//
//  Created by Aymen Abbassia on 04/11/2025.
//

struct Team: Decodable {
    let idTeam: String
    let name: String
    let image: String?
    let league: String?
    
    private enum CodingKeys: String, CodingKey {
        case idTeam = "idTeam"
        case name = "strTeam"
        case image = "strBadge"
        case league = "strLeague"
    }
}

struct TeamsResponse: Decodable {
    let teams: [Team]?
}
