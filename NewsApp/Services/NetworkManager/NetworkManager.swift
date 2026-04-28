//
//  NetworkManager.swift
//  NewsApp
//
//  Created by Иван Гришин on 27.04.2026.
//

import Foundation

protocol NetworkManager {
    
    /// Получить ленту новостей
    /// - Parameters:
    ///   - page: Номер страницы
    ///   - count: Колличество новостей на странице
    /// - Returns: Массив с моделями новостей
    func fetchNews(page: Int, count: Int) async throws -> [MetaNews]
    
    /// Получить данные изображения по ссылке
    /// - Parameter url: ссылка на изображение
    /// - Returns: Данные изображения
    func fetchImageData(from url: URL) async throws -> Data
    
}

final class DefaultNetworkManager: NetworkManager {
    
    // MARK: - Private Properties
    
    private let session: URLSession
    private let decoder: JSONDecoder
    
    // MARK: - Initializer
    
    init(
        session: URLSession,
        decoder: JSONDecoder
    ) {
        self.session = session
        self.decoder = decoder
    }
    
    // MARK: - Public Methods
    
    func fetchNews(page: Int, count: Int) async throws -> [MetaNews] {
        let api = NewsApi.news(page: page, count: count)
        let (data, _) = try await session.data(for: api.asURLRequest())
        return try decoder.decode(NewsDTO.self, from: data).asDamain()
    }
    
    func fetchImageData(from url: URL) async throws -> Data {
        var request = URLRequest(url: url)
        request.timeoutInterval = NewsApi.timeoutInterval
        return try await session.data(for: request).0
    }
    
}
