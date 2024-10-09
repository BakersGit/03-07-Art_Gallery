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
    let isHighlight: Bool
    let accessionYear: String
    let primaryImage: String
    let primaryImageSmall: String?
    let additionalImages: [String]
    let department: String
    let objectName: String
    let title: String
    let objectWikidata_URL: String
    let artistDisplayName: String
    let country: String
}
