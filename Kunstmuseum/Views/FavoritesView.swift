//
//  FavoritesView.swift
//  Kunstmuseum
//
//  Created by Kai Becker on 09.10.24.
//

import SwiftUI


struct FavoritesView: View {
    
    @EnvironmentObject var viewModel: ArtViewModel
    
    
    var body: some View {
           VStack(alignment: .center) {
               if viewModel.favoriteArtObjects.isEmpty {
                   Text("No Favorites yet")
                   
               } else {
                   
                   List(viewModel.favoriteArtObjects) { object in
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
