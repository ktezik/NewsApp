//
//  AppDelegate.swift
//  NewsApp
//
//  Created by Иван Гришин on 27.04.2026.
//

import UIKit

@main
class AppDelegate: UIResponder, UIApplicationDelegate {
    
    // MARK: - Public Properties
    
    var window: UIWindow?
    
    // MARK: - Private Properties
    
    private let services = ServiceLayer()
    
    // MARK: - Public Methods
    
    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        
        window = UIWindow(frame: UIScreen.main.bounds)
        window?.rootViewController = UINavigationController(
            rootViewController: MainScreenAssembly(services: services).create()
        )
        window?.makeKeyAndVisible()
        
        return true
    }
    
}


