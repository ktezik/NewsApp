//
//  NewsApi.swift
//  NewsApp
//
//  Created by Иван Гришин on 27.04.2026.
//

import Foundation

// MARK: - Api

enum NewsApi {
    
    static let baseURLString = "https://webapi.autodoc.ru"
    static let timeoutInterval: TimeInterval = 10
    
    case news(page: Int, count: Int)
    
}

// MARK: - URLRequestConvertible -

extension NewsApi {
    
    func asURLRequest() throws -> URLRequest {
        let url = try NewsApi
            .baseURLString
            .asURL()
            .appendingPathComponent(path)
        
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = method
        urlRequest.timeoutInterval = NewsApi.timeoutInterval
        
        return urlRequest
    }
    
    
    
}

// MARK: - Helpers

private extension NewsApi {
    
    var path: String {
        switch self {
            case .news(let page, let count):
                return "api/news/\(page)/\(count)"
        }
    }
    
    var method: String {
        switch self {
            case .news:
                return "GET"
        }
    }
    
}
