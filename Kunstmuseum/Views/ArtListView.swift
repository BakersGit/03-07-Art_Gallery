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
     /**
        TextField("suche.....", text: $viewModel.searchString)
        Button("Suche") {
            viewModel.loadSearchResult()
        }
        List(viewModel.searchResult) { searchResult in
            Text(searchResult.title)
        }
        */
        
        
        List(viewModel.artObjects) { object in
            NavigationLink(destination: ArtDetailView(artObject: object)) {
                VStack(alignment: .center) {
                    VStack{
                        AsyncImage(url: URL( string: object.primaryImageSmall ?? object.primaryImage )) { image in
                            image
                                .resizable()
                                .scaledToFit()
                                .frame(width: 220, height: 220)
                                .clipShape(RoundedRectangle(cornerRadius: 15))
                            
                        }
                        placeholder: {
                            ProgressView()
                        }
                        Text(object.title)
                            .frame(maxWidth: 220)
                            .padding(.top, 15)
                        Text(object.artistDisplayName.isEmpty ? "- Artist unknown -" : "- \(object.artistDisplayName) -")
                            .font(.subheadline)
                            .fontWeight(.bold)
                            .frame(maxWidth: 220)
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
        .onAppear() {
            Task {
                viewModel.fetchArt()
            }
        }
    }
}
 //       .scrollContentBackground(.hidden)
 //       .background(RoundedRectangle(cornerRadius: 15).fill(LinearGradient(gradient: Gradient(colors: [Color.brown, Color.gray.opacity(0.8)]), startPoint: .topLeading, endPoint: .bottomLeading)).ignoresSafeArea(edges: .top))

#Preview {
    ArtListView()
}
