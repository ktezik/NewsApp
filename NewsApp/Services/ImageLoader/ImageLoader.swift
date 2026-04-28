//
//  ImageLoader.swift
//  NewsApp
//
//  Created by Иван Гришин on 27.04.2026.
//

import UIKit

protocol ImageLoader {
    
    /// Загрузить изображение по ссылке
    func loadImage(from url: URL) async throws -> UIImage?
    /// Получить изображение из кэша если есть
    func getImage(from url: URL?) -> UIImage?
    
}

final class DefaultImageLoader: ImageLoader {
    
    // MARK: - Private Properties
    
    private let memoryCache = NSCache<NSURL, UIImage>()
    private let diskCacheDirectory: URL
    private let fileManager = FileManager.default
    private let urlSession: URLSession
    
    private let tasksQueue = DispatchQueue(label: "imageLoaderTasks")
    private var runningTasks: [URL: Task<UIImage?, Error>] = [:]
    
    // MARK: - Initialization
    
    init(urlSession: URLSession = .shared) {
        self.urlSession = urlSession
        
        let caches = fileManager.urls(for: .cachesDirectory, in: .userDomainMask).first!
        diskCacheDirectory = caches.appendingPathComponent("ImageCache", isDirectory: true)
        try? fileManager.createDirectory(at: diskCacheDirectory, withIntermediateDirectories: true)
        
        memoryCache.countLimit = 200
        memoryCache.totalCostLimit = 100 * 1024 * 1024
    }
    
    // MARK: - Public Methods
    
    func loadImage(from url: URL) async throws -> UIImage? {
        if let cached = memoryCache.object(forKey: url as NSURL) {
            return cached
        }
        
        if let diskImage = try? loadFromDisk(url: url) {
            memoryCache.setObject(diskImage, forKey: url as NSURL)
            return diskImage
        }
        
        return try await loadFromNetwork(url: url)
    }
    
    func getImage(from url: URL?) -> UIImage? {
        guard let url else { return nil }
        
        if let cached = memoryCache.object(forKey: url as NSURL) {
            return cached
        }
        
        if let diskImage = try? loadFromDisk(url: url) {
            memoryCache.setObject(diskImage, forKey: url as NSURL)
            return diskImage
        }
        
        return nil
    }
    
    // MARK: - Private Helpers
    
    private func diskFileURL(for url: URL) -> URL {
        let fileName = url.absoluteString.addingPercentEncoding(withAllowedCharacters: .alphanumerics)
        ?? url.lastPathComponent
        return diskCacheDirectory.appendingPathComponent(fileName)
    }
    
    private func loadFromDisk(url: URL) throws -> UIImage? {
        let fileURL = diskFileURL(for: url)
        guard fileManager.fileExists(atPath: fileURL.path) else { return nil }
        let data = try Data(contentsOf: fileURL)
        return UIImage(data: data)
    }
    
    private func saveToDisk(data: Data, url: URL) {
        let fileURL = diskFileURL(for: url)
        try? data.write(to: fileURL, options: .atomic)
    }
    
    private func loadFromNetwork(url: URL) async throws -> UIImage? {
        let existingTask: Task<UIImage?, Error>? = tasksQueue.sync {
            runningTasks[url]
        }
        
        if let existingTask = existingTask {
            return try await existingTask.value
        }
        
        let task = Task<UIImage?, Error> { [weak self] in
            guard let self else { return nil }
            
            let (data, _) = try await self.urlSession.data(from: url)
            guard let image = UIImage(data: data) else { return nil }
            
            self.memoryCache.setObject(image, forKey: url as NSURL)
            self.saveToDisk(data: data, url: url)
            return image
        }
        
        tasksQueue.sync {
            runningTasks[url] = task
        }
        
        let image = try await task.value
        
        tasksQueue.sync {
            runningTasks[url] = nil
        }
        
        return image
    }
    
}
