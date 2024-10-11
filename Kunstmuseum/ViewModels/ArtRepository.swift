//
//  ArtRepository.swift
//  Kunstmuseum
//
//  Created by Kai Becker on 11.10.24.
//

import Foundation

class ArtRepository {
    
    
    func fetchArtApi() async throws -> [ArtObject] {
        
        guard let objectIds = try await getArtObjects().objectIDs else {
            throw HTTPError.fetchFailed
            //  self.artObjects.removeAll()
        }
        var artObjects: [ArtObject] = []
        
        for id in objectIds {
            let artObject = try await fetchArtObjectDetails(for: id)
            artObjects.append(artObject)
        }
        // Anzahlausgabe zur Kontrolle der Elemente print(self.artObjects.count)
        return artObjects
    }
    
    
    
    func getArtObjects() async throws -> ArtObjectResponse {
        let urlString = "https://collectionapi.metmuseum.org/public/collection/v1/search?isHighlight=true&q=maori"
        
        guard let url = URL(string: urlString) else {
            throw HTTPError.invalidURL
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        return try JSONDecoder().decode(ArtObjectResponse.self, from: data)
    }
    
    func fetchArtObjectDetails(for objectId: Int) async throws -> ArtObject {
        let urlString = "https://collectionapi.metmuseum.org/public/collection/v1/objects/\(objectId)"
        
        guard let url = URL(string: urlString) else {
            throw HTTPError.invalidURL
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        return try JSONDecoder().decode(ArtObject.self, from: data)
    }
    
}


