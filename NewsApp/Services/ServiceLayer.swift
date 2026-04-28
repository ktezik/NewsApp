//
//  ServiceLayer.swift
//  NewsApp
//
//  Created by Иван Гришин on 27.04.2026.
//

import Foundation

final class ServiceLayer {
    
    // MARK: - Public Properties
    
    /// Сетевой менеджер
    private(set) var networkManager: NetworkManager
    private(set) var imageLoader: ImageLoader
    
    // MARK: - Initializer
    
    init(
        networkManager: NetworkManager = DefaultNetworkManager(
            session: .shared,
            decoder: JSONDecoder()
        ),
        imageLoader: ImageLoader = DefaultImageLoader(
            urlSession: .shared
        )
    ) {
        self.networkManager = networkManager
        self.imageLoader = imageLoader
    }
    
}
