//
//  MockArtServices.swift
//  Artsy
//
//  Created by Archana Kumari on 01/12/25.
//

import Foundation

struct MockArtServices: ArtServicesProtocol {
    func fetchArtList(for text: String) async throws -> [ArtWork] {
        // Return empty array for list, or you can add mock data here too
        return []
    }
    
    func fetchArtDetails(for artId: Int) async throws -> ArtDetailsResponse {
        // Mock response data - using proper JSON escaping
        let mockJSON = """
        {
            "id": 25970258,
            "title": "Mount Equinox, Winter",
            "image": "https://img.artsearch.io/artworks/mount_equinox_winter_rockwell_kent_1921.jpg",
            "start_date": 1921,
            "end_date": 1921,
            "author": "Rockwell Kent",
            "origin": "United States",
            "art_types": ["painting"],
            "subjects": ["landscape"],
            "materials": ["canvas", "paint", "oil_paint"],
            "description": "\\"Mount Equinox, Winter,\\" created by Rockwell Kent in 1921, is a striking painting that captures the serene yet dynamic essence of a winter landscape. The composition features a panoramic view of Mount Equinox, dominated by soft yet vivid colors that evoke a sense of calm and stillness. In the foreground, a deer leaps gracefully across a snow-covered expanse, embodying a sense of freedom and vitality against the tranquil backdrop.\\n\\nThe mountain's contours are rendered with a blend of warm and cool tones, showcasing Kent's unique approach to color, which enhances the emotional depth of the scene. The sky transitions from deep blues to light aqua, imbuing the painting with a sense of the day's fleeting light. The stark contrast between the crisp white snow and the rich earth tones of the mountainside draws attention to both the natural beauty and the harshness of winter.\\n\\nThis work reflects Kent's fascination with the American landscape and his ability to infuse it with a sense of mythic grandeur. The depiction of wildlife harmonizes with the setting, underscoring the relationship between nature and its inhabitants. Overall, \\"Mount Equinox, Winter\\" stands as a testament to Kent's mastery in blending realism with an expressive, almost romantic quality, marking a significant contribution to early 20th-century American art."
        }
        """
        
        guard let data = mockJSON.data(using: .utf8) else {
            throw NSError(domain: "MockError", code: -1, userInfo: [NSLocalizedDescriptionKey: "Failed to create mock data"])
        }
        
        // Add a small delay to simulate network call
        try await Task.sleep(nanoseconds: 500_000_000) // 0.5 seconds
        
        let decoded = try JSONDecoder().decode(ArtDetailsResponse.self, from: data)
        return decoded
    }
}

