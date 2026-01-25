//
//  ResponseCache.swift
//  Artsy
//
//  Created by Archana Kumari on 01/12/25.
//

import Foundation

actor ResponseCache {
    static let shared = ResponseCache()
    
    private var cache: [String: CachedResponse] = [:]
    private let maxCacheSize = 50
    private let cacheExpirationTime: TimeInterval = 3600 // 1 hour
    
    private init() {}
    
    struct CachedResponse {
        let data: Data
        let timestamp: Date
    }
    
    func getResponse(for key: String) -> Data? {
        guard let cached = cache[key] else { return nil }
        
        // Check if cache is expired
        if Date().timeIntervalSince(cached.timestamp) > cacheExpirationTime {
            cache.removeValue(forKey: key)
            return nil
        }
        
        return cached.data
    }
    
    func setResponse(_ data: Data, for key: String) {
        // If cache is full, remove oldest entries
        if cache.count >= maxCacheSize {
            let sortedCache = cache.sorted { $0.value.timestamp < $1.value.timestamp }
            if let oldestKey = sortedCache.first?.key {
                cache.removeValue(forKey: oldestKey)
            }
        }
        
        cache[key] = CachedResponse(data: data, timestamp: Date())
    }
    
    func clearCache() {
        cache.removeAll()
    }
    
    nonisolated func getCacheKey(for query: String) -> String {
        return "artworks_\(query)"
    }
    
    nonisolated func getCacheKey(for artId: Int) -> String {
        return "artdetails_\(artId)"
    }
}

