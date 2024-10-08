//
//  ArtViewModel.swift
//  Kunstmuseum
//
//  Created by Kai Becker on 08.10.24.
//

import Foundation

@MainActor
class ArtViewModel: ObservableObject {
    
    @Published var artobjects: [ArtObject] = []
    
}
