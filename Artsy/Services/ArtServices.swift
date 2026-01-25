//
//  ArtServices.swift
//  Artsy
//
//  Created by Archana Kumari on 01/12/25.
//

import Foundation

protocol ArtServicesProtocol {
    func fetchArtList(for text: String) async throws -> [ArtWork]
    func fetchArtDetails(for artId: Int) async throws -> ArtDetailsResponse
}

struct ArtServices: ArtServicesProtocol {
    let apiKey: String

    func fetchArtList(for text: String) async throws -> [ArtWork] {
        let request = ArtListRequest(query: text, apiKey: apiKey)
        
        guard let url = request.url else {
            throw NSError(domain: "InvalidURL", code: -1, userInfo: [NSLocalizedDescriptionKey: "Failed to create URL"])
        }
        
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "GET"
        urlRequest.setValue(apiKey, forHTTPHeaderField: "api-key")
        urlRequest.setValue("application/json", forHTTPHeaderField: "Accept")
        
        let (data, response) = try await URLSession.shared.data(for: urlRequest)
        
        // Check HTTP response
        if let httpResponse = response as? HTTPURLResponse {
            guard (200...299).contains(httpResponse.statusCode) else {
                let errorMessage: String
                switch httpResponse.statusCode {
                case 402:
                    errorMessage = "API key expired or payment required. Please check your API key."
                case 401:
                    errorMessage = "Invalid API key. Please check your API key."
                case 429:
                    errorMessage = "Rate limit exceeded. Please try again later."
                default:
                    errorMessage = "HTTP \(httpResponse.statusCode): \(HTTPURLResponse.localizedString(forStatusCode: httpResponse.statusCode))"
                }
                throw NSError(domain: "HTTPError", code: httpResponse.statusCode, userInfo: [NSLocalizedDescriptionKey: errorMessage])
            }
        }
        
        let decoded = try JSONDecoder().decode(ArtWorksResponse.self, from: data)
        
        return decoded.artworks
    }
    
    func fetchArtDetails(for artId: Int) async throws -> ArtDetailsResponse {
        let request = ArtListDetailsRequest(apiKey: apiKey, id: artId)
        
        guard let url = request.url else {
            throw NSError(domain: "InvalidURL", code: -1, userInfo: [NSLocalizedDescriptionKey: "Failed to create URL"])
        }
        
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "GET"
        urlRequest.setValue(apiKey, forHTTPHeaderField: "api-key")
        urlRequest.setValue("application/json", forHTTPHeaderField: "Accept")
        
        let (data, response) = try await URLSession.shared.data(for: urlRequest)
        
        // Check HTTP response
        if let httpResponse = response as? HTTPURLResponse {
            guard (200...299).contains(httpResponse.statusCode) else {
                let errorMessage: String
                switch httpResponse.statusCode {
                case 402:
                    errorMessage = "API key expired or payment required. Please check your API key."
                case 401:
                    errorMessage = "Invalid API key. Please check your API key."
                case 429:
                    errorMessage = "Rate limit exceeded. Please try again later."
                default:
                    errorMessage = "HTTP \(httpResponse.statusCode): \(HTTPURLResponse.localizedString(forStatusCode: httpResponse.statusCode))"
                }
                throw NSError(domain: "HTTPError", code: httpResponse.statusCode, userInfo: [NSLocalizedDescriptionKey: errorMessage])
            }
        }
        
        let decoded = try JSONDecoder().decode(ArtDetailsResponse.self, from: data)
        
        return decoded
    }
}

