//
//  FavoritesView.swift
//  Kunstmuseum
//
//  Created by Kai Becker on 09.10.24.

import SwiftUI

struct FavoritesView: View {
    
    @EnvironmentObject var viewModel: ArtViewModel
    
    var body: some View {
        VStack(alignment: .center) {
            if viewModel.favoriteArtObjects.isEmpty {
                Text("No Favorites yet")
                
            } else {
                
                List(viewModel.favoriteArtObjects) { object in
                    Text("Favorites: \(viewModel.favoriteArtObjects.count)")
                    NavigationLink(destination: ArtDetailView(artObject: object)) {
                        VStack(alignment: .center) {
                            VStack{
                                AsyncImage(url: URL( string: object.primaryImageSmall ?? object.primaryImage )) { image in
                                    image
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 120, height: 120)
                                        .clipShape(RoundedRectangle(cornerRadius: 15))
                                    
                                }
                                placeholder: {
                                    ProgressView()
                                }
                                Text(object.title)
                                    .frame(maxWidth: 200)
                                    .padding(.top, 15)
                                Text(object.artistDisplayName.isEmpty ? "- Artist unknown -" : "- \(object.artistDisplayName) -")
                                    .font(.subheadline)
                                    .fontWeight(.bold)
                                    .frame(maxWidth: 200)
                                    .padding(.top, 10)
                            }
                            .padding()
                            .background(RoundedRectangle(cornerRadius: 15).fill(LinearGradient(gradient: Gradient(colors: [Color.gray.opacity(0.3), Color.white]), startPoint: .topTrailing, endPoint: .bottomLeading)))
                            .shadow(radius: 4)
                        }
                        .frame(maxWidth: .infinity)
                        .navigationTitle("Favorites")
                    }
                    .swipeActions {
                        Button(role: .destructive) {
                            viewModel.removeFavorite(object: object)
                        } label: {
                            Label("Remove", systemImage: "trash.fill")
                        }
                    }
                }
            }
        }
    }
}
#Preview {
    FavoritesView()
}
