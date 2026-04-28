//
//  MainScreenAssembly.swift
//  NewsApp
//
//  Created by Иван Гришин on 27.04.2026.
//

import UIKit

final class MainScreenAssembly {
    
    // MARK: - Private Properties
    
    private let services: ServiceLayer
    
    // MARK: - Initializer
    
    init(services: ServiceLayer) {
        self.services = services
    }
    
    // MARK: - Public Methods
    
    func create() -> UIViewController {
        let router = DefaultMainScreenRouter()
        let viewModel = DefaultMainViewModel(
            services: services,
            router: router
        )
        let viewController = MainViewController(viewModel: viewModel)
        router.controller = viewController
        return viewController
    }
    
}
