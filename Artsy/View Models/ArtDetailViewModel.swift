//
//  ArtDetailViewModel.swift
//  Artsy
//
//  Created by Archana Kumari on 01/12/25.
//

import Foundation

@MainActor
final class ArtDetailViewModel: ObservableObject {
    
    @Published var artDetails: ArtDetailsResponse?
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    private let artServices: ArtServicesProtocol
    
    // Set useMockData to true to use mock data instead of API
    init(artId: Int, useMockData: Bool = false, artServices: ArtServicesProtocol? = nil) {
        if let artServices = artServices {
            self.artServices = artServices
        } else if useMockData {
            self.artServices = MockArtServices()
        } else {
            self.artServices = ArtServices(apiKey: "1ff09e001c66499ab36865b7566291bb")
        }
        loadArtDetails(artId: artId)
    }
    
    func loadArtDetails(artId: Int) {
        isLoading = true
        errorMessage = nil
        
        Task {
            do {
                let details = try await self.artServices.fetchArtDetails(for: artId)
                self.artDetails = details
                self.isLoading = false
            } catch {
                self.errorMessage = error.localizedDescription
                self.isLoading = false
            }
        }
    }
}
