//
//  MainScreenRouter.swift
//  NewsApp
//
//  Created by Иван Гришин on 27.04.2026.
//

import Foundation

protocol MainScreenRouter {
    
    /// Открыть веб представление по ссылке
    /// - Parameter url: ссылка на веб ресурс
    func openWebView(with url: URL)
    
}
