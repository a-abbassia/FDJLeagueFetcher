//
//  NetworkErrors.swift
//  FDJLeagueFetcher
//
//  Created by Aymen Abbassia on 03/11/2025.
//

import Foundation

enum NetworkError: LocalizedError {
    case invalidURL
    case noData
    case decodingError
    case serverError(statusCode: Int)
    case networkFailure(Error)
    case unknown
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "L'URL de la requête est invalide."
        case .noData:
            return "Aucune donnée reçue du serveur."
        case .decodingError:
            return "Erreur lors de l'analyse des données."
        case .serverError(let statusCode):
            return "Erreur serveur (Code: \(statusCode))."
        case .networkFailure(let error):
            return "Erreur réseau: \(error.localizedDescription)"
        case .unknown:
            return "Une erreur inconnue s'est produite."
        }
    }
}
