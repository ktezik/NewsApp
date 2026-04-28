//
//  DefaultMainViewModel.swift
//  NewsApp
//
//  Created by Иван Гришин on 27.04.2026.
//

import Foundation
import Combine
import UIKit

final class DefaultMainViewModel {
    
    // MARK: - Private Subjects
    
    private var newsModelSubject = PassthroughSubject<[NewsItem], Never>()
    private var isInitialLoadingSubject = CurrentValueSubject<Bool, Never>(true)
    private var isLoadingNextPageSubject = CurrentValueSubject<Bool, Never>(false)
    private var errorMessageSubject = PassthroughSubject<String, Never>()
    
    // MARK: - Private Properties
    
    private let services: ServiceLayer
    private let router: MainScreenRouter
    
    private var news: [MetaNews] = []
    private var currentNewsItems: [NewsItem] = []
    private var currentPage = 1
    private var pageSize = 15
    private var canLoadMore = true
    private var isLoading = false
    
    private var loadingTask: Task<Void, Never>?
    private var imageLoadingTasks: [Int: Task<Void, Never>] = [:]
    
    private let dateFormatter: DateFormatter = {
        let dateFormatter = DateFormatter()
        dateFormatter.locale = Locale(identifier: "ru_RU")
        dateFormatter.dateFormat = "d MMM yyyy"
        return dateFormatter
    }()
    
    // MARK: - Initializer
    
    init(
        services: ServiceLayer,
        router: MainScreenRouter
    ) {
        self.services = services
        self.router = router
    }
    
    // MARK: - Private Methods
    
    private func loadNews() {
        isLoading = true
        loadingTask?.cancel()
        
        loadingTask = Task { [weak self] in
            guard let self else { return }
            
            do {
                let fetchedNews = try await self.services.networkManager.fetchNews(
                    page: self.currentPage,
                    count: self.pageSize
                )
                
                if Task.isCancelled {
                    self.isLoadingNextPageSubject.send(false)
                    return
                }
                
                let newItems = fetchedNews.filter { newItem in
                    !self.news.contains(where: { $0.id == newItem.id })
                }
                
                let newsItems = getNewsItems(from: newItems)
                
                self.news.append(contentsOf: newItems)
                self.currentNewsItems.append(contentsOf: newsItems)
                self.currentPage += 1
                
                if fetchedNews.count < self.pageSize {
                    self.canLoadMore = false
                }
                
                self.newsModelSubject.send(currentNewsItems)
                
                for meta in newItems {
                    if let url = meta.imageURL {
                        self.loadImage(for: meta.id, url: url)
                    }
                }
            } catch {
                if !Task.isCancelled {
                    self.errorMessageSubject.send(error.localizedDescription)
                }
            }
            
            if !Task.isCancelled {
                self.isInitialLoadingSubject.send(false)
                self.isLoadingNextPageSubject.send(false)
                self.isLoading = false
            }
        }
    }
    
    private func getNewsItems(from model: [MetaNews]) -> [NewsItem] {
        model.map { news in
            var publishedDate = "Дата пуб.: -"
            if let newsPublishedDate = news.publishedDate {
                publishedDate = dateFormatter.string(from: newsPublishedDate)
            }
            
            return NewsItem(
                id: news.id,
                title: news.title,
                publishedDate: publishedDate,
                categoryType: news.categoryType,
                image: services.imageLoader.getImage(from: news.imageURL)
            )
        }
    }
    
    private func loadImage(for id: Int, url: URL) {
        let task = Task { [weak self] in
            guard let self else { return }
            let image = try? await self.services.imageLoader.loadImage(from: url)
            
            guard !Task.isCancelled, let image = image else { return }
            
            await MainActor.run {
                if let index = self.news.firstIndex(where: { $0.id == id }) {
                    self.currentNewsItems[index].image = image
                    self.newsModelSubject.send(self.currentNewsItems)
                }
            }
        }
        imageLoadingTasks[id] = task
    }
    
}

// MARK: - MainViewModel -

extension DefaultMainViewModel: MainViewModel {
    
    var newsModel: AnyPublisher<[NewsItem], Never> {
        newsModelSubject.eraseToAnyPublisher()
    }
    
    var isInitialLoading: AnyPublisher<Bool, Never> {
        isInitialLoadingSubject.eraseToAnyPublisher()
    }
    
    var isLoadingNextPage: AnyPublisher<Bool, Never> {
        isLoadingNextPageSubject.eraseToAnyPublisher()
    }
    
    var errorMessage: AnyPublisher<String, Never> {
        errorMessageSubject.eraseToAnyPublisher()
    }
    
    var newsCount: Int {
        news.count
    }
    
    func onViewDidLoad() {
        isInitialLoadingSubject.send(true)
        loadNews()
    }
    
    func openDetail(at index: Int) {
        guard
            news.indices.contains(index),
            let newsURL = news[index].url
        else {
            errorMessageSubject.send("Не удается открыть новость")
            return
        }
        router.openWebView(with: newsURL)
    }
    
    func loadNextPage() {
        guard !isLoading, canLoadMore else { return }
        isLoadingNextPageSubject.send(true)
        loadNews()
    }
    
    func refresh() {
        loadingTask?.cancel()
        imageLoadingTasks.values.forEach({ $0.cancel() })
        imageLoadingTasks.removeAll()
        currentPage = 1
        canLoadMore = true
        news.removeAll()
        currentNewsItems.removeAll()
        isInitialLoadingSubject.send(true)
        isLoadingNextPageSubject.send(false)
        newsModelSubject.send(currentNewsItems)
        loadNews()
    }
    
}
