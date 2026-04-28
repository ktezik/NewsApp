//
//  NetworkError.swift
//  NewsApp
//
//  Created by Иван Гришин on 27.04.2026.
//

import Foundation

enum NetworkError: LocalizedError {
    
    case invalidURL

    var errorDescription: String? {
        switch self {
            case .invalidURL:
                "Некорректная ссылка"
        }
    }
    
}
