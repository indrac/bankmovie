//
//  ImageCacheService.swift
//  BankMovie
//
//  Created by Indra Cahyadi on 02/06/26.
//
import Combine
import SwiftUI

class ImageCacheService {
    static let shared = ImageCacheService()
    
    private let cache = NSCache<NSString, UIImage>()
    
    private init() {
        cache.countLimit = 200
        cache.totalCostLimit = 100 * 1024 * 1024 // 100 MB
    }
    
    func set(_ image: UIImage, forKey key: String) {
        cache.setObject(image, forKey: key as NSString)
    }
    
    func get(forKey key: String) -> UIImage? {
        return cache.object(forKey: key as NSString)
    }
    
    func remove(forKey key: String) {
        cache.removeObject(forKey: key as NSString)
    }
    
    func clearAll() {
        cache.removeAllObjects()
    }
}

// MARK: - Async Image Loader
@MainActor
class ImageLoader: ObservableObject {
    @Published var image: UIImage?
    @Published var isLoading = false
    
    private let cache = ImageCacheService.shared
    
    func loadImage(from url: URL) {
        let urlString = url.absoluteString

        // Check cache first
        if let cachedImage = cache.get(forKey: urlString) {
            self.image = cachedImage
            return
        }

        isLoading = true

        Task {
            do {
                let (data, _) = try await URLSession.shared.data(from: url)
                if let loadedImage = UIImage(data: data) {
                    cache.set(loadedImage, forKey: urlString)
                    self.image = loadedImage
                }
                isLoading = false
            } catch {
                print("Failed to load image: \(error.localizedDescription)")
                isLoading = false
            }
        }
    }
}
