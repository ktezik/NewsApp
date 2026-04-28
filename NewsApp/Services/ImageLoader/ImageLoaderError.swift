//
//  ImageLoaderError.swift
//  NewsApp
//
//  Created by Иван Гришин on 28.04.2026.
//

import Foundation

enum ImageLoaderError: LocalizedError {
    
    case noImage

    var errorDescription: String? {
        switch self {
            case .noImage:
                "Не получилось загрузить изображение"
        }
    }
    
}
