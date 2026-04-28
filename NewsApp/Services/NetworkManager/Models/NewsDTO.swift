//
//  NewsDTO.swift
//  NewsApp
//
//  Created by Иван Гришин on 27.04.2026.
//

import Foundation

struct NewsDTO: Codable {
    let news: [Item]
    let totalCount: Int
    
    struct Item: Codable {
        let id: Int
        let title: String
        let description: String?
        let publishedDate: String
        let url: String
        let fullUrl: String
        let titleImageUrl: String?
        let categoryType: String
        
        func asDomain() -> MetaNews {
            let formatter = ISO8601DateFormatter()
            formatter.formatOptions = [.withFullDate]
            
            return MetaNews(
                id: id,
                title: title,
                description: description,
                publishedDate: formatter.date(from: publishedDate),
                url: URL(string: fullUrl),
                imageURL: titleImageUrl != nil ? URL(string: titleImageUrl!) : nil,
                categoryType: categoryType
            )
        }
    }
}

// MARK: - Domainable -

extension NewsDTO {
    
    func asDamain() -> [MetaNews] {
        news.map({ $0.asDomain() })
    }
    
}
