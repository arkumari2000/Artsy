//
//  CircularTagView.swift
//  Artsy
//
//  Created by Archana Kumari on 01/12/25.
//

import SwiftUI

struct CircularTagView: View {
    let text: String
    let color: Color
    
    var body: some View {
        Text(text.capitalized)
            .font(.system(size: 14, weight: .medium))
            .foregroundColor(.white)
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            .background(
                Capsule()
                    .fill(color.opacity(0.8))
            )
    }
}

#Preview {
    HStack {
        CircularTagView(text: "Painting", color: .purple)
        CircularTagView(text: "Landscape", color: .orange)
        CircularTagView(text: "Oil Paint", color: .yellow)
    }
    .padding()
}

