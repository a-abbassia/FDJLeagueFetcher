# FDJLeagueFetcher

Une application basique qui cherche les championnats à l'aide d'une search bar avec autocomplétion en consommant une API et affiche la liste des équipes du championnat triées par ordre anti-alphabétique en n’affichant qu’1 équipe sur 2. Le projet a été construit avec **l'architecture MVVM et une couche Repository**  avec les concepts de **SwiftUI**.

## Couches

- **Core**: Couche transverse qui regroupe les classes partagées dans toute l'application, on peut trouver les Composants, constantes, Helpers... 

- **Resources**: Couche des ressources graphiques

- **Screens**: Couche qui regroupe tout les écrans de l'application en respectant l'architecture MVVM (Models, Views, ViewModels).
 
- **Services**: Couche qui regroupe tout les services consommé par tout les écrans de l'application, nous trouverons ici le service Networking pour les appels web services. Le pattern Repository est placé ici.

## Fonctionnalités

- 🔍 **Recherche intelligente** : Barre de recherche native avec autocomplétion des ligues
- 📱 **Grid View** : Affichage des équipes en grille 2 colonnes avec lazy loading.
- 🎯 **Filtrage avancé** : Tri anti-alphabétique et affichage d'1 équipe sur 2.
- 🖼️ **Images asynchrones** : Chargement optimisé des badges d'équipes.
- ⚠️ **Gestion d'erreurs** : Messages d'erreur clairs avec possibilité de réessayer.

## Technologies utilisées

- **SwiftUI**
- **Combine**
- **async/await**
- **Testing**

## Design Patterns

✅ **MVVM**
✅ **Repository**
✅ **Dependency Injection**
✅ **Observer**

