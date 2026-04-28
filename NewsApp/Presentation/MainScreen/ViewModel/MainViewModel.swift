//
//  MainViewModel.swift
//  NewsApp
//
//  Created by Иван Гришин on 27.04.2026.
//

import Foundation
import Combine

protocol MainViewModel {
    
    var newsModel: AnyPublisher<[NewsItem], Never> { get }
    var isInitialLoading: AnyPublisher<Bool, Never> { get }
    var isLoadingNextPage: AnyPublisher<Bool, Never> { get }
    var errorMessage: AnyPublisher<String, Never> { get }
    
    var newsCount: Int { get }
    
    func onViewDidLoad()
    func openDetail(at index: Int)
    
    func loadNextPage()
    func refresh()
    
}
