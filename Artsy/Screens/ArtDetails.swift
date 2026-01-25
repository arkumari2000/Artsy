//
//  ArtDetails.swift
//  Artsy
//
//  Created by Archana Kumari on 01/12/25.
//

import SwiftUI

struct ArtDetails: View {
    
    let artId: Int
    @StateObject private var viewModel: ArtDetailViewModel
    
    init(artId: Int, useMockData: Bool = false) {
        self.artId = artId
        _viewModel = StateObject(wrappedValue: ArtDetailViewModel(artId: artId, useMockData: useMockData))
    }
    
    var body: some View {
        ZStack {
            if viewModel.isLoading {
                ProgressView()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else if let errorMessage = viewModel.errorMessage {
                VStack(spacing: 16) {
                    Image(systemName: "exclamationmark.triangle")
                        .font(.system(size: 50))
                        .foregroundColor(.red)
                    Text(errorMessage)
                        .font(.headline)
                        .foregroundColor(.red)
                        .multilineTextAlignment(.center)
                        .padding()
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else if let artDetails = viewModel.artDetails {
                // Full screen gradient background
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color.black.opacity(0.9),
                        Color.black.opacity(0.95),
                        Color.black
                    ]),
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 0) {
                        // Artwork Image with overlay
                        ZStack(alignment: .bottom) {
                            CachedAsyncImage(url: URL(string: artDetails.image)) {
                                $0
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                            } placeholder: {
                                ProgressView()
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 400)
                            }
                            .frame(width: 400, height: 400)
                            .clipped()
                            
                            // Gradient overlay on image
                            LinearGradient(
                                gradient: Gradient(colors: [
                                    .clear,
                                    .black.opacity(0.7),
                                    .black.opacity(0.9)
                                ]),
                                startPoint: .top,
                                endPoint: .bottom
                            )
                            .frame(height: 400)
                            
                            // Info overlay box
                            ArtInfoOverlay(
                                title: artDetails.title,
                                author: artDetails.author,
                                startDate: artDetails.startDate,
                                endDate: artDetails.endDate,
                                origin: artDetails.origin
                            )
                            .padding(.bottom, 20)
                        }
                        
                        // Content on gradient background
                        VStack(spacing: 32) {
                            // Description
                            Text(artDetails.description)
                                .font(.system(size: 16))
                                .foregroundColor(.white.opacity(0.9))
                                .lineSpacing(6)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .fixedSize(horizontal: false, vertical: true)
                                .padding(.horizontal, 20)
                                .padding(.top, 30)
                            
                            // Tag Sections - Center aligned
                            VStack(spacing: 32) {
                                // Art Types
                                if !artDetails.artTypes.isEmpty {
                                    TagSectionView(
                                        title: "Style",
                                        tags: artDetails.artTypes,
                                        color: .purple
                                    )
                                }
                                
                                // Subjects/Themes
                                if !artDetails.subjects.isEmpty {
                                    TagSectionView(
                                        title: "Themes",
                                        tags: artDetails.subjects,
                                        color: .orange
                                    )
                                }
                                
                                // Materials
                                if !artDetails.materials.isEmpty {
                                    TagSectionView(
                                        title: "Medium",
                                        tags: artDetails.materials,
                                        color: .yellow
                                    )
                                }
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.horizontal, 20)
                            .padding(.bottom, 40)
                        }
                    }
                }
                .scrollIndicators(.hidden)
            }
        }
        .ignoresSafeArea(edges: .top)
        .navigationBarTitleDisplayMode(.inline)
    }
}


#Preview {
    NavigationStack {
        ArtDetails(artId: 25970258, useMockData: true)
    }
}
