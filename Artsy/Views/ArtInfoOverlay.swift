//
//  ArtInfoOverlay.swift
//  Artsy
//
//  Created by Archana Kumari on 01/12/25.
//

import SwiftUI

struct ArtInfoOverlay: View {
    let title: String
    let author: String
    let startDate: Int
    let endDate: Int
    let origin: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 24, weight: .bold))
                .foregroundColor(.white)
                .lineLimit(2)
            
            HStack(spacing: 8) {
                Text(author)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white.opacity(0.9))
                
                Text("•")
                    .foregroundColor(.white.opacity(0.7))
                
                if startDate == endDate {
                    Text("\(startDate)")
                        .font(.system(size: 14))
                        .foregroundColor(.white.opacity(0.8))
                } else {
                    Text("\(startDate) - \(endDate)")
                        .font(.system(size: 14))
                        .foregroundColor(.white.opacity(0.8))
                }
                
                if !origin.isEmpty {
                    Text("•")
                        .foregroundColor(.white.opacity(0.7))
                    
                    Text(origin)
                        .font(.system(size: 14))
                        .foregroundColor(.white.opacity(0.8))
                }
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.black.opacity(0.6))
        )
        .padding(.horizontal, 20)
    }
}

#Preview {
    ZStack {
        Color.gray
        ArtInfoOverlay(
            title: "Mount Equinox, Winter",
            author: "Rockwell Kent",
            startDate: 1921,
            endDate: 1921,
            origin: "United States"
        )
        .frame(maxHeight: .infinity, alignment: .bottom)
    }
}

