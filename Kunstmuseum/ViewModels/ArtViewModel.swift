//
//  ArtViewModel.swift
//  Kunstmuseum
//
//  Created by Kai Becker on 08.10.24.
//

import Foundation

@MainActor
class ArtViewModel: ObservableObject {
    
    @Published private(set) var artObjects: [ArtObject] = []
    

    @Published private(set) var favoriteArtObjects: [ArtObject] = []
  
   
    func addFavorite(object: ArtObject) {
        favoriteArtObjects.append(object)
    }
    
    func removeFavorite(object: ArtObject) {
        
        if let index = favoriteArtObjects.firstIndex(where: { $0.id == object.id}) {
            favoriteArtObjects.remove(at: index)
        }
    }
    
    func addOrRemove (object: ArtObject) {
        if favoriteArtObjects.contains(where: { $0.id == object.id}) {
            removeFavorite(object: object)
        } else {
            addFavorite(object: object)
        }
    }
    
    func fetchArt() {
        Task {
            do {
                guard let objectIds = try await getArtObjects().objectIDs else { return }
                self.artObjects.removeAll()

                for id in objectIds {
                    let artObject = try await fetchArtObjectDetails(for: id)
                    self.artObjects.append(artObject)
                }
                // Anzahlausgabe zur Kontrolle der Elemente
                print(self.artObjects.count)
            } catch let error as HTTPError {
                print(error.message)
            } catch {
                print(error)
            }
        }
    }

    private func getArtObjects() async throws -> ArtObjectResponse {
        let urlString = "https://collectionapi.metmuseum.org/public/collection/v1/search?isHighlight=true&q=maori"
        
        guard let url = URL(string: urlString) else {
            throw HTTPError.invalidURL
        }

        let (data, _) = try await URLSession.shared.data(from: url)
        return try JSONDecoder().decode(ArtObjectResponse.self, from: data)
    }

    private func fetchArtObjectDetails(for objectId: Int) async throws -> ArtObject {
        let urlString = "https://collectionapi.metmuseum.org/public/collection/v1/objects/\(objectId)"
        
        guard let url = URL(string: urlString) else {
            throw HTTPError.invalidURL
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        return try JSONDecoder().decode(ArtObject.self, from: data)
    }
    
}
