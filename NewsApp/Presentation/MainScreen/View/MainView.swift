//
//  MainView.swift
//  NewsApp
//
//  Created by Иван Гришин on 27.04.2026.
//

import UIKit

final class MainView: UIView {
    
    // MARK: - Constants
    
    private enum Constants {
        static let cellSpacing: CGFloat = 12
        static let cellEstimatedHeight: CGFloat = 160
        static let cellFooterHeight: CGFloat = 60
        static let sectionInsets: NSDirectionalEdgeInsets = NSDirectionalEdgeInsets(
            top: 8,
            leading: 16,
            bottom: 8,
            trailing: 16
        )
    }
    
    // MARK: - Public Properties
    
    private(set) var refreshControl = UIRefreshControl()
    
    private(set) lazy var collectionView: UICollectionView = {
        let collectionView = UICollectionView(
            frame: bounds,
            collectionViewLayout: createLayout()
        )
        return collectionView
    }()
    
    // MARK: - Private Properties
    
    private let activityIndicator: UIActivityIndicatorView = {
        let view = UIActivityIndicatorView(style: .large)
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let loaderView: UIView = {
        let view = UIView()
        view.isHidden = true
        view.backgroundColor = .systemBackground
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    // MARK: - Initializer
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupCollectionView()
        setupLoader()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Public Methods
    
    func setLoading(_ isLoading: Bool) {
        isLoading ? activityIndicator.startAnimating() : activityIndicator.stopAnimating()
        loaderView.isHidden = !isLoading
    }
    
    // MARK: - Private Methods
    
    private func setupLoader() {
        loaderView.addSubview(activityIndicator)
        addSubview(loaderView)
        
        NSLayoutConstraint.activate([
            loaderView.topAnchor.constraint(equalTo: topAnchor),
            loaderView.bottomAnchor.constraint(equalTo: bottomAnchor),
            loaderView.leadingAnchor.constraint(equalTo: leadingAnchor),
            loaderView.trailingAnchor.constraint(equalTo: trailingAnchor),
            
            activityIndicator.topAnchor.constraint(equalTo: loaderView.topAnchor),
            activityIndicator.bottomAnchor.constraint(equalTo: loaderView.bottomAnchor),
            activityIndicator.leadingAnchor.constraint(equalTo: loaderView.leadingAnchor),
            activityIndicator.trailingAnchor.constraint(equalTo: loaderView.trailingAnchor)
        ])
    }
    
    private func setupCollectionView() {
        collectionView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        collectionView.backgroundColor = .systemBackground
        addSubview(collectionView)
    }
    
    private func createLayout() -> UICollectionViewCompositionalLayout {
        let layout = UICollectionViewCompositionalLayout { [weak self] sectionIndex, environment in
            guard let self else { return nil }
            let section = Section(rawValue: sectionIndex) ?? .main
            switch section {
                case .main:
                    let isPad = environment.traitCollection.userInterfaceIdiom == .pad
                    return self.createNewsSection(isPad: isPad)
                case .footer:
                    return self.createFooterSection()
            }
        }
        return layout
    }
    
    private func createNewsSection(isPad: Bool) -> NSCollectionLayoutSection {
        let itemSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(isPad ? 0.5 : 1.0),
            heightDimension: .absolute(Constants.cellEstimatedHeight)
        )
        let item = NSCollectionLayoutItem(layoutSize: itemSize)
        
        let groupSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(1.0),
            heightDimension: .absolute(Constants.cellEstimatedHeight)
        )
        let group = NSCollectionLayoutGroup.horizontal(
            layoutSize: groupSize,
            subitem: item,
            count: isPad ? 2 : 1
        )
        group.interItemSpacing = .fixed(Constants.cellSpacing)
        
        let section = NSCollectionLayoutSection(group: group)
        section.contentInsets = Constants.sectionInsets
        section.interGroupSpacing = Constants.cellSpacing
        
        return section
    }
    
    private func createFooterSection() -> NSCollectionLayoutSection {
        let itemSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(1.0),
            heightDimension: .absolute(Constants.cellFooterHeight)
        )
        let item = NSCollectionLayoutItem(layoutSize: itemSize)
        let groupSize = NSCollectionLayoutSize(
            widthDimension: .fractionalWidth(1.0),
            heightDimension: .absolute(Constants.cellFooterHeight)
        )
        let group = NSCollectionLayoutGroup.vertical(layoutSize: groupSize, subitems: [item])
        return NSCollectionLayoutSection(group: group)
    }
    
}
