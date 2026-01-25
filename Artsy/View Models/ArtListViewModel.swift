//
//  ArtListViewModel.swift
//  Artsy
//
//  Created by Archana Kumari on 01/12/25.
//

import Foundation

@MainActor
final class ArtListViewModel: ObservableObject {
    
    @Published var searchText: String = "Landscape Paintings"
    @Published var artworks: [ArtWork] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    private let artServices: ArtServicesProtocol

    init(artServices: ArtServicesProtocol = ArtServices(apiKey: "1ff09e001c66499ab36865b7566291bb")) {
        self.artServices = artServices
    }
    
    func loadArtWorks() {

        isLoading = true
        errorMessage = nil
        
        Task {
            do {
                let arts = try await self.artServices.fetchArtList(for: searchText)
                self.artworks = arts
                self.isLoading = false
            } catch {
                self.errorMessage = error.localizedDescription
                self.isLoading = false
            }
        }
    }
}
