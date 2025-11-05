//
//  Strings.swift
//  FDJLeagueFetcher
//
//  Created by Aymen Abbassia on 05/11/2025.
//

enum Strings {
    enum Navigation {
        static let title = "Paris Sportifs"
        static let cancel = "Annuler"
    }
    
    enum Search {
        static let placeholder = "Rechercher une ligue..."
    }
    
    enum Loading {
        static let message = "Chargement..."
    }
    
    enum Empty {
        static let title = "Aucune équipe affichée"
        static let subtitle = "Recherchez et sélectionnez une ligue"
    }
    
    enum Error {
        static let title = "Erreur"
        static let retry = "Réessayer"
        static let invalidURL = "L'URL de la requête est invalide."
        static let noData = "Aucune donnée reçue du serveur."
        static let decodingError = "Erreur lors de l'analyse des données."
        static let serverError = "Erreur serveur (Code: %d)."
        static let networkFailure = "Erreur réseau: %@"
        static let unknown = "Une erreur inconnue s'est produite."
        static let unexpected = "Une erreur inattendue s'est produite."
    }
    
    enum Teams {
        static let headerFormat = "Équipes de %@"
    }
}
