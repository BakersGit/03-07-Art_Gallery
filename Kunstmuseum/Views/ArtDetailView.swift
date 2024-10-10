//
//  ArtDetailView.swift
//  Kunstmuseum
//
//  Created by Kai Becker on 09.10.24.
//

import SwiftUI


struct ArtDetailView: View {
    
    @State private var isActive: Bool = false
    
    @EnvironmentObject var viewmodel: ArtViewModel
    
    let artObject: ArtObject
    
    var body: some View {
        VStack(alignment: .center) {
            AsyncImage(url: URL(string: artObject.primaryImage)) { image in
                image
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: 350, maxHeight: 350)
                    .padding()
                    .background(RoundedRectangle(cornerRadius: 15).fill(LinearGradient(gradient: Gradient(colors: [Color.gray.opacity(0.3), Color.white]), startPoint: .topTrailing, endPoint: .bottomLeading)))
                    .shadow(radius: 7)
            } placeholder: {
                ProgressView()
            }
            .padding()
            
            Text(artObject.artistDisplayName.isEmpty ? "- Artist unknown -" : "- \(artObject.artistDisplayName) -")
                .font(.footnote)
                .padding([.leading, .trailing], 20)
                .padding(.top, 5)
                .frame(maxWidth: 350)
            
            Text(artObject.title)
                .font(.title)
                .fontWeight(.bold)
                .padding([.leading, .trailing], 20)
                .padding(.top, 10)
                .frame(maxWidth: 350)
                .multilineTextAlignment(.center)
            
            Text("Medium: \(artObject.objectName)\nDepartment: \(artObject.department)\nAccess: \(artObject.accessionYear)")
                .font(.body)
                .padding([.leading, .trailing], 20)
                .padding(.top, 10)
                .padding(.bottom, 10)
                .frame(maxWidth: 350)
            
            Button {
                viewmodel.addOrRemove(object: artObject)
                if isActive == true {isActive = false
                } else {
                    isActive = true }
            } label: {
                Image(systemName: isActive ? "heart.fill" : "heart")
                    .foregroundColor(isActive ? .red : .gray)
            }
            
        }
        .onAppear() {
            if viewmodel.favoriteArtObjects.contains(where: { $0.id == artObject.id})
            {
                isActive = true
            } else {
                isActive = false
            }
        }
        
        .background(RoundedRectangle(cornerRadius: 15).fill(LinearGradient(gradient: Gradient(colors: [Color.brown, Color.gray.opacity(0.8)]), startPoint: .topLeading, endPoint: .bottomLeading)).ignoresSafeArea(edges: .top))
        Spacer()
            .navigationTitle("Art Details")
    }
}

/* Toolbar statt button? 
 .toolbar {
          ToolbarItem(placement: .navigationBarTrailing) {
              Button(action: {
                  if viewmodel.favoriteArtObjects.contains(where: { $0.id == artObject.id})
                  {
                      isActive = true
                  } else {
                      isActive = false
                  }
              }) {
                  Image(systemName: isActive ? "heart.fill" : "heart")
                      .foregroundColor(isActive ? .red : .gray)
              }
          }
      }
 */
