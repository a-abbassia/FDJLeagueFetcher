//
//  LeagueEndpoint.swift
//  FDJLeagueFetcher
//
//  Created by Aymen Abbassia on 03/11/2025.
//

enum LeaguesEndpoint: Endpoint {
    case allLeagues
    case teamsByLeague(leagueName: String)
    
    var baseURL: String {
        return "https://www.thesportsdb.com/api/v1/json/123"
    }
    
    var path: String {
        switch self {
        case .allLeagues:
            return "/all_leagues.php"
        case .teamsByLeague:
            return "/search_all_teams.php"
        }
    }
    
    var method: HTTPMethod {
        return .get
    }
    
    var headers: [String: String]? {
        return ["Content-Type": "application/json"]
    }
    
    var parameters: [String: String]? {
        switch self {
        case .allLeagues:
            return nil
        case .teamsByLeague(let leagueName):
            return ["l": leagueName]
        }
    }
}
