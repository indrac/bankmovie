//
//  CacheService.swift
//  BankMovie
//
//  Created by Indra Cahyadi on 02/06/26.
//

import Foundation

class CacheService {
    static let shared = CacheService()
    
    private let cache = NSCache<NSString, CacheEntry>()
    private let expirationInterval: TimeInterval = 3600 // 1 hour
    
    private init() {
        cache.countLimit = 100
        cache.totalCostLimit = 50 * 1024 * 1024 // 50 MB
    }
    
    func set<T: Codable>(_ value: T, forKey key: String) {
        let entry = CacheEntry(value: value, expirationDate: Date().addingTimeInterval(expirationInterval))
        cache.setObject(entry, forKey: key as NSString)
    }
    
    func get<T: Codable>(forKey key: String) -> T? {
        guard let entry = cache.object(forKey: key as NSString) else {
            return nil
        }
        
        // Check if cache has expired
        if entry.expirationDate < Date() {
            cache.removeObject(forKey: key as NSString)
            return nil
        }
        
        return entry.value as? T
    }
    
    func remove(forKey key: String) {
        cache.removeObject(forKey: key as NSString)
    }
    
    func clearAll() {
        cache.removeAllObjects()
    }
}

// MARK: - Cache Entry
private class CacheEntry {
    let value: Any
    let expirationDate: Date
    
    init(value: Any, expirationDate: Date) {
        self.value = value
        self.expirationDate = expirationDate
    }
}
