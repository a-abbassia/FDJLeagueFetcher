//
//  League.swift
//  FDJLeagueFetcher
//
//  Created by Aymen Abbassia on 04/11/2025.
//

struct League: Decodable {
    let idLeague: String
    let name: String
    let sport: String
    
    private enum CodingKeys: String, CodingKey {
        case idLeague = "idLeague"
        case name = "strLeague"
        case sport = "strSport"
    }
}

struct LeaguesResponse: Decodable {
    let leagues: [League]
}
