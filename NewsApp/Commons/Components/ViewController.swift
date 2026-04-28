//
//  ViewController.swift
//  NewsApp
//
//  Created by Иван Гришин on 27.04.2026.
//

import UIKit
import Combine

class ViewController<View: UIView>: UIViewController {
    
    // MARK: - Public Properties
    
    private(set) var contentView = View()
    
    // MARK: - Private Propeties
    
    private var cancellableSet = Set<AnyCancellable>()
    
    // MARK: - Initializer
    
    deinit {
        cancellableSet.forEach({ $0.cancel() })
    }
    
    // MARK: - Life Cycle
    
    override func loadView() {
        view = contentView
    }
    
    // MARK: - Public Methods
    
    final func bind<T>(_ publisher: AnyPublisher<T, Never>, sink: @escaping (T) -> Void) {
        publisher.receive(on: DispatchQueue.main)
            .sink(receiveValue: sink)
            .store(in: &cancellableSet)
    }
    
}
