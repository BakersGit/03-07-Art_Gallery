//
//  ArtObjectResponse.swift
//  Kunstmuseum
//
//  Created by Kai Becker on 08.10.24.
//

import Foundation

struct ArtObjectResponse: Codable {
    let total: Int
    let objectIDs: [Int]?
}
