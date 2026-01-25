//
//  Request Models.swift
//  Artsy
//
//  Created by Archana Kumari on 01/12/25.
//

import Foundation

struct ArtListRequest {
    
    var query: String
    var apiKey: String
    
    var url: URL? {
        var components = URLComponents()
        components.scheme = "https"
        components.host = "api.artsearch.io"
        components.path = "/artworks"
        components.queryItems = [
            URLQueryItem(name: "query", value: query),
            URLQueryItem(name: "offset", value: "0"),
            URLQueryItem(name: "number", value: "10"),
            URLQueryItem(name: "api-key", value: apiKey)
        ]
        
        return components.url
    }
}

struct ArtListDetailsRequest {
    
    var apiKey: String
    var id: Int
    
    var url: URL? {
        var components = URLComponents()
        components.scheme = "https"
        components.host = "api.artsearch.io"
        components.path = "/artworks/\(String(id))"
        components.queryItems = [
            URLQueryItem(name: "api-key", value: apiKey)
        ]
        
        return components.url
    }
}
