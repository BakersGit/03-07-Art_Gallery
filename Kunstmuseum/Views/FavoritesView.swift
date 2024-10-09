//
//  FavoritesView.swift
//  Kunstmuseum
//
//  Created by Kai Becker on 09.10.24.
//

import SwiftUI


struct FavoritesView: View {
    
    var favoriteArtObjects: [ArtObject] = []
    
    var body: some View {
           VStack {
               if favoriteArtObjects.isEmpty {
                   Text("No Favorites yet")
                   
               } else {
                   
                   List(favoriteArtObjects) { object in
                       Text(object.title)
                       Text(object.artistDisplayName)

                   }
               }
           }
           .navigationTitle("Favorites")
       }
   }
#Preview {
    FavoritesView()
}
