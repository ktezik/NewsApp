//
//  DefaultMainScreenRouter.swift
//  NewsApp
//
//  Created by Иван Гришин on 27.04.2026.
//

import UIKit

final class DefaultMainScreenRouter: MainScreenRouter {
    
    // MARK: - Public Properties
    
    var controller: UIViewController?
    
    // MARK: - Public Methods
    
    func openWebView(with url: URL) {
        let webController = WebViewController(url: url)
        controller?.present(webController, animated: true)
    }
    
}
