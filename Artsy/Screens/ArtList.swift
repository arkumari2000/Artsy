//
//  ArtList.swift
//  Artsy
//
//  Created by Archana Kumari on 01/12/25.
//

import SwiftUI

struct ArtList: View {
    
    @StateObject private var viewModel = ArtListViewModel()
    @State private var selectedArtId: Int?
    
    var body: some View {
        Group {
            if viewModel.isLoading {
                ProgressView()
            } else if let errorMessage = viewModel.errorMessage {
                Text(errorMessage)
                    .font(.system(size: 30, weight: .bold))
                    .foregroundStyle(.red)
            } else {
                ScrollView {
                    VStack(spacing: 16) {
                        ForEach(Array(viewModel.artworks.enumerated()), id: \.element.id) { index, art in
                            ArtImageTitleCard(
                                art: art,
                                priority: index < 3 ? .high : .normal
                            )
                            .onTapGesture {
                                selectedArtId = art.id
                            }
                        }
                    }
                    .padding()
                }
            }
        }
        .navigationDestination(item: $selectedArtId) { artId in
            ArtDetails(artId: artId)
        }
        .searchable(text: $viewModel.searchText)
        .onSubmit(of: .search) {
            viewModel.loadArtWorks()
        }
        .scrollIndicators(.hidden)
        .navigationTitle("Artsy")
        .navigationBarTitleDisplayMode(.large)
        .onAppear{
            viewModel.loadArtWorks()
        }
    }
}

#Preview {
    ArtList()
}
