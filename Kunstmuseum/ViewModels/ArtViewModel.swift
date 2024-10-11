//
//  ArtViewModel.swift
//  Kunstmuseum
//
//  Created by Kai Becker on 08.10.24.
//
import Foundation

class ArtViewModel: Observable, ObservableObject {
    
    @Published var artObjects: [ArtObject] = []
    @Published var favoriteArtObjects: [ArtObject] = []
    
    // @Published var searchResult: [ArtObject] = []
    @Published var searchString: String = ""
    
    let repository = ArtRepository()
    
    func fetchArt () async {
        do {
            let artObjects = try await repository.fetchArtApi(searchString: searchString)
            DispatchQueue.main.async{
                print(artObjects.count)
                self.artObjects = artObjects
            }
        } catch {
            print("Error: \(error)")
            
        }
    }
    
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
    
}
