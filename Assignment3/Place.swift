//
//  Place.swift
//  Assignment3
//
//  Created by Eezy Mongo on 2025-10-03.
//

import Foundation

struct Place: Identifiable, Codable {
    var id = UUID()
    var name: String
    var description: String
    var location: String
    var imagePath: String? = nil
}
