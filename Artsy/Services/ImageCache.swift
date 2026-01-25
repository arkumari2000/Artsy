//
//  ImageCache.swift
//  Artsy
//
//  Created by Archana Kumari on 01/12/25.
//

import Foundation
import SwiftUI

actor ImageCache {
    static let shared = ImageCache()
    
    private var cache: [String: UIImage] = [:]
    private var loadingTasks: [String: Task<UIImage?, Error>] = [:]
    private let maxCacheSize = 100 // Maximum number of images to cache
    private let semaphore = AsyncSemaphore(value: 3) // Load max 3 images concurrently
    
    private init() {}
    
    func getImage(for urlString: String) -> UIImage? {
        return cache[urlString]
    }
    
    func setImage(_ image: UIImage, for urlString: String) {
        // If cache is full, remove oldest entries (simple FIFO)
        if cache.count >= maxCacheSize {
            let firstKey = cache.keys.first
            cache.removeValue(forKey: firstKey ?? "")
        }
        cache[urlString] = image
    }
    
    func clearCache() {
        cache.removeAll()
        loadingTasks.removeAll()
    }
    
    func loadImage(urlString: String, priority: ImageLoadPriority) async -> UIImage? {
        // Check cache first
        if let cached = cache[urlString] {
            return cached
        }
        
        // Check if already loading
        if let existingTask = loadingTasks[urlString] {
            return try? await existingTask.value
        }
        
        // Create loading task with semaphore for concurrency control
        let task = Task<UIImage?, Error> {
            await semaphore.wait()
            defer { Task { await semaphore.signal() } }
            
            guard let url = URL(string: urlString) else { return nil }
            
            // Add small delay for normal priority to allow high priority to load first
            if priority == .normal {
                try? await Task.sleep(nanoseconds: 50_000_000) // 0.05 second delay
            }
            
            let (data, _) = try await URLSession.shared.data(from: url)
            return UIImage(data: data)
        }
        
        loadingTasks[urlString] = task
        
        if let image = try? await task.value {
            await setImage(image, for: urlString)
            loadingTasks.removeValue(forKey: urlString)
            return image
        }
        
        loadingTasks.removeValue(forKey: urlString)
        return nil
    }
}

// Simple async semaphore for concurrency control
actor AsyncSemaphore {
    private var value: Int
    private var waiters: [CheckedContinuation<Void, Never>] = []
    
    init(value: Int) {
        self.value = value
    }
    
    func wait() async {
        if value > 0 {
            value -= 1
        } else {
            await withCheckedContinuation { continuation in
                waiters.append(continuation)
            }
        }
    }
    
    func signal() {
        if let waiter = waiters.first {
            waiters.removeFirst()
            waiter.resume()
        } else {
            value += 1
        }
    }
}

enum ImageLoadPriority {
    case high
    case normal
}

// Cached AsyncImage view with sequential loading support
struct CachedAsyncImage<Content: View, Placeholder: View>: View {
    let url: URL?
    let priority: ImageLoadPriority
    @ViewBuilder let content: (Image) -> Content
    @ViewBuilder let placeholder: () -> Placeholder
    
    @State private var cachedImage: UIImage?
    @State private var isLoading = true
    
    init(url: URL?, priority: ImageLoadPriority = .normal, @ViewBuilder content: @escaping (Image) -> Content, @ViewBuilder placeholder: @escaping () -> Placeholder) {
        self.url = url
        self.priority = priority
        self.content = content
        self.placeholder = placeholder
    }
    
    var body: some View {
        Group {
            if let cachedImage = cachedImage {
                content(Image(uiImage: cachedImage))
            } else if isLoading {
                placeholder()
            } else {
                placeholder()
            }
        }
        .task {
            await loadImage()
        }
    }
    
    private func loadImage() async {
        guard let url = url else {
            isLoading = false
            return
        }
        
        let urlString = url.absoluteString
        
        // Use the cache's loadImage method which handles priority and concurrency
        if let image = await ImageCache.shared.loadImage(urlString: urlString, priority: priority) {
            cachedImage = image
        }
        
        isLoading = false
    }
}

