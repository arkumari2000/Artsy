//
//  ArtImageTitleCard.swift
//  Artsy
//
//  Created by Archana Kumari on 01/12/25.
//

import SwiftUI

struct ArtImageTitleCard: View {
    
    var art: ArtWork
    var priority: ImageLoadPriority = .normal
    
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            // Cached Image with priority loading
            CachedAsyncImage(url: URL(string: art.image), priority: priority) {
                $0
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(maxWidth: .infinity)
                    .frame(width: 380, height: 450)
                    .clipped()
            } placeholder: {
                ProgressView()
                    .frame(maxWidth: .infinity)
                    .frame(height: 450)
            }
            
            // Gradient overlay
            LinearGradient(
                gradient: Gradient(colors: [.clear, .black.opacity(0.6)]),
                startPoint: .top,
                endPoint: .bottom
            )
            .frame(maxWidth: .infinity)
            .frame(width: 380, height: 450)
            .overlay(alignment: .bottomLeading) {
                Text(art.title)
                    .font(.title)
                    .foregroundColor(.white)
                    .padding()
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
    }
}

#Preview {
    let art = ArtWork(id: 25318188,
                      title: "Mount Equinox, Winter",
                      image: "https://img.artsearch.io/artworks/mount_equinox_winter_rockwell_kent_1921.jpg")
    ArtImageTitleCard(art: art)
}
