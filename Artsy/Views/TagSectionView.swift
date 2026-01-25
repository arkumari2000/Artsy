//
//  TagSectionView.swift
//  Artsy
//
//  Created by Archana Kumari on 01/12/25.
//

import SwiftUI

struct TagSectionView: View {
    let title: String
    let tags: [String]
    let color: Color
    
    var body: some View {
        VStack(spacing: 16) {
            Text(title)
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.white)
            
            // Center-aligned wrapping tags using LazyVGrid
            TagGridView(tags: tags, color: color, spacing: 12)
        }
        .frame(maxWidth: .infinity)
    }
}

// Simple grid-based tag view
struct TagGridView: View {
    let tags: [String]
    let color: Color
    let spacing: CGFloat
    
    var body: some View {
        LazyVGrid(
            columns: [
                GridItem(.adaptive(minimum: 100), spacing: spacing)
            ],
            alignment: .center,
            spacing: spacing
        ) {
            ForEach(tags, id: \.self) { tag in
                CircularTagView(text: tag, color: color)
            }
        }
    }
}

#Preview {
    ZStack {
        Color.black
        TagSectionView(
            title: "Style",
            tags: ["Painting", "Surrealism"],
            color: .purple
        )
    }
}

