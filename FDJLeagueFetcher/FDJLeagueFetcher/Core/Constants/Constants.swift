//
//  Constants.swift
//  FDJLeagueFetcher
//
//  Created by Aymen Abbassia on 05/11/2025.
//

enum Constants {
    enum Network {
        static let baseURL = "https://www.thesportsdb.com/api/v1/json/123"
        static let contentTypeKey = "Content-Type"
        static let contentTypeValue = "application/json"
    }
    
    enum Endpoints {
        static let allLeagues = "/all_leagues.php"
        static let searchTeams = "/search_all_teams.php"
        static let leagueParameter = "l"
    }
}
