//
//  MainViewController.swift
//  NewsApp
//
//  Created by Иван Гришин on 27.04.2026.
//

import UIKit
import Combine

final class MainViewController: ViewController<MainView> {
    
    // MARK: - Types
    
    private enum Item: Hashable {
        case news(NewsItem)
        case footer
    }
    
    // MARK: - Private Properties
    
    private let viewModel: MainViewModel
    private var dataSource: UICollectionViewDiffableDataSource<Section, Item>?
    
    // MARK: - Initializer
    
    init(viewModel: MainViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Life Cycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureCollection()
        configureDataSource()
        setupRefreshControl()
        configureBindings()
        viewModel.onViewDidLoad()
    }
    
    // MARK: - Actions
    
    @objc private func refreshAction() {
        viewModel.refresh()
    }
    
    // MARK: - Private Methods
    
    private func configureBindings() {
        bind(viewModel.isInitialLoading) { [weak self] isLoading in
            self?.contentView.setLoading(isLoading)
        }
        
        bind(viewModel.newsModel) { [weak self] newsItems in
            self?.updateNewsSnapshot(with: newsItems)
            self?.contentView.refreshControl.endRefreshing()
        }
        
        bind(viewModel.isLoadingNextPage) { [weak self] isLoading in
            self?.updateFooter(visible: isLoading)
        }
        
        bind(viewModel.errorMessage) { [weak self] message in
            self?.showError(message)
        }
    }
    
    private func configureCollection() {
        contentView.collectionView.delegate = self
        contentView.collectionView.register(cell: NewsCell.self)
        contentView.collectionView.register(cell: LoadingFooterCell.self)
    }
    
    private func configureDataSource() {
        dataSource = UICollectionViewDiffableDataSource<Section, Item>(
            collectionView: contentView.collectionView
        ) { (collectionView, indexPath, item) -> UICollectionViewCell? in
            
            switch item {
                case .news(let newsItem):
                    let cell: NewsCell = collectionView.dequeueCell(for: indexPath)
                    cell.configure(with: newsItem)
                    return cell
                case .footer:
                    let cell: LoadingFooterCell = collectionView.dequeueCell(for: indexPath)
                    cell.startAnimating()
                    return cell
            }
        }
    }
    
    private func updateNewsSnapshot(with newsItems: [NewsItem]) {
        guard let dataSource = dataSource else { return }
        var snapshot = dataSource.snapshot()
        
        if !snapshot.sectionIdentifiers.contains(.main) {
            snapshot.appendSections([.main])
        }
        
        let currentMainItems = snapshot.itemIdentifiers(inSection: .main)
        snapshot.deleteItems(currentMainItems)
        
        let newItems = newsItems.map { Item.news($0) }
        snapshot.appendItems(newItems, toSection: .main)
        
        dataSource.apply(snapshot, animatingDifferences: false)
    }
    
    private func updateFooter(visible: Bool) {
        guard let dataSource = dataSource else { return }
        var snapshot = dataSource.snapshot()
        
        if visible {
            if !snapshot.sectionIdentifiers.contains(.footer) {
                snapshot.appendSections([.footer])
            }
            if snapshot.itemIdentifiers(inSection: .footer).isEmpty {
                snapshot.appendItems([.footer], toSection: .footer)
            }
        } else if snapshot.sectionIdentifiers.contains(.footer) {
            snapshot.deleteSections([.footer])
        }
        
        dataSource.apply(snapshot, animatingDifferences: false)
    }
    
    private func setupRefreshControl() {
        contentView.collectionView.refreshControl = contentView.refreshControl
        contentView.refreshControl.addTarget(self, action: #selector(refreshAction), for: .valueChanged)
    }
    
    private func showError(_ message: String) {
        let alert = UIAlertController(title: "Ошибка", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
    
}

// MARK: - UICollectionViewDelegate -

extension MainViewController: UICollectionViewDelegate {
    
    func collectionView(
        _ collectionView: UICollectionView,
        shouldSelectItemAt indexPath: IndexPath
    ) -> Bool {
        return indexPath.section == Section.main.rawValue
    }
    
    func collectionView(
        _ collectionView: UICollectionView,
        willDisplay cell: UICollectionViewCell,
        forItemAt indexPath: IndexPath
    ) {
        guard indexPath.item >= viewModel.newsCount - 4 else { return }
        viewModel.loadNextPage()
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        viewModel.openDetail(at: indexPath.item)
    }
    
}
