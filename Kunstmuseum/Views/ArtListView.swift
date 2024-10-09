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
        

    
        List(viewModel.artObjects) { object in
            VStack(alignment: .center) {
                AsyncImage(url: URL( string: object.primaryImage ?? "" )) { image in
                    image
                        .resizable()
                        .scaledToFill()
                        .frame(width: 220, height: 220)
                        .clipShape(RoundedRectangle(cornerRadius: 15))
                    
                }
                placeholder: {
                    ProgressView()
                }
                Text(object.title)
                    .padding(.top, 15)
                Text(object.artistDisplayName.isEmpty ? "- Künstler unbekannt -" : "- \(object.artistDisplayName) -")
                     .font(.subheadline)
                     .fontWeight(.bold)
            }
            .frame(maxWidth: .infinity)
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
