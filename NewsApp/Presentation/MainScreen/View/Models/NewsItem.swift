//
//  NewsItem.swift
//  NewsApp
//
//  Created by Иван Гришин on 28.04.2026.
//

import UIKit

struct NewsItem: Hashable {
    let id: Int
    let title: String
    let publishedDate: String
    let categoryType: String
    var image: UIImage?
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
    
    static func == (lhs: NewsItem, rhs: NewsItem) -> Bool {
        lhs.id == rhs.id
    }
}
