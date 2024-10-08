//
//  ArtObject.swift
//  Kunstmuseum
//
//  Created by Kai Becker on 08.10.24.
//

import Foundation


struct ArtObject: Codable, Identifiable {
    
    var id: Int { objectID }
    
    let objectID: Int
    let title: String
    let artistDisplayName: String
    let primaryImage: String?
}
