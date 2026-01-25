//
//  Response Models.swift
//  Artsy
//
//  Created by Archana Kumari on 01/12/25.
//

import Foundation

struct ArtWorksResponse: Codable {
    let available: Int
    let number: Int
    let offset: Int
    let artworks: [ArtWork]
}

struct ArtWork: Codable, Identifiable {
    let id: Int
    let title: String
    let image: String
}

struct ArtDetailsResponse: Codable, Identifiable {
    let id: Int
    let title: String
    let image: String
    let startDate: Int
    let endDate: Int
    let author: String
    let origin: String
    let artTypes: [String]
    let subjects: [String]
    let materials: [String]
    let description: String
    
    enum CodingKeys: String, CodingKey {
        case id, title, image, author, origin, subjects, materials, description
        case startDate = "start_date"
        case endDate = "end_date"
        case artTypes = "art_types"
    }
}

