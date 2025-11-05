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
        return Constants.Network.baseURL
    }
    
    var path: String {
        switch self {
        case .allLeagues:
            return Constants.Endpoints.allLeagues
        case .teamsByLeague:
            return Constants.Endpoints.searchTeams
        }
    }
    
    var method: HTTPMethod {
        return .get
    }
    
    var headers: [String: String]? {
        return [Constants.Network.contentTypeKey: Constants.Network.contentTypeValue]
    }
    
    var parameters: [String: String]? {
        switch self {
        case .allLeagues:
            return nil
        case .teamsByLeague(let leagueName):
            return [Constants.Endpoints.leagueParameter: leagueName]
        }
    }
}
