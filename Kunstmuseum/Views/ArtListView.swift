//
//  ArtListView.swift
//  Kunstmuseum
//
//  Created by Kai Becker on 08.10.24.
//

import SwiftUI

struct ArtListView: View {
    
    @EnvironmentObject var viewModel: ArtViewModel
    
    var body: some View {
        
        HStack {
            TextField("Suche", text: $viewModel.searchString )
                .textFieldStyle(.roundedBorder)
            Button {
                viewModel.artObjects.removeAll()
                Task {
                    await viewModel.fetchArt()
                }
                
            } label: {
                Image(systemName: "magnifyingglass")
            }

            }.buttonStyle(.borderedProminent)
                .padding()
        
        
        List(viewModel.artObjects) { object in
            NavigationLink(destination: ArtDetailView(artObject: object)) {
                VStack(alignment: .center) {
                    Text("Artworks found: \(viewModel.artObjects.count)")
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
                .navigationTitle("Gallery")
            }
        }
 /*       .onAppear() {
            Task {
                viewModel.fetchArt()
            }
        }
  */
    }
}

#Preview {
    ArtListView()
}
