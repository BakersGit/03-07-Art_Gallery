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
                VStack{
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
                    .padding(.top, 10)
                }
                .padding()
                .background(RoundedRectangle(cornerRadius: 15).fill(LinearGradient(gradient: Gradient(colors: [Color.gray.opacity(0.5), Color.white]), startPoint: .topTrailing, endPoint: .bottomLeading)))
                .shadow(radius: 4)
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
