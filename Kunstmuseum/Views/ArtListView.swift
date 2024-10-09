//
//  ArtListView.swift
//  Kunstmuseum
//
//  Created by Kai Becker on 08.10.24.
//

import SwiftUI

struct ArtListView: View {
    
    @StateObject var viewModel = ArtViewModel()
    
    var body: some View {
        
        VStack{
            List(viewModel.artObjects) { object in
                HStack{
                    AsyncImage(url: URL( string: object.primaryImage ?? "" )) { image in
                        image
                            .resizable()
                            .scaledToFit()
                            .frame(width: 100, height: 100)
                            .clipShape(RoundedRectangle(cornerRadius: 15))
                        
                    }
                    placeholder: {
                        ProgressView()
                    }
                    Text(object.artistDisplayName)
                        .font(.subheadline)
                        .fontWeight(.bold)
                    Text(object.title)
                }
            }
        }
        .onAppear() {
            Task {
                viewModel.fetchArt()
            }
        }
    }
}
#Preview {
    ArtListView()
}
