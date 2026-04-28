//
//  String+Extension.swift
//  NewsApp
//
//  Created by Иван Гришин on 27.04.2026.
//

import Foundation

extension String {
    
    func asURL() throws -> URL {
        guard let url = URL(string: self) else {
            throw NetworkError.invalidURL
        }

        return url
    }
    
}
