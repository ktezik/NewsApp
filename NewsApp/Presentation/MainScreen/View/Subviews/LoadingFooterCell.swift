//
//  LoadingFooterCell.swift
//  NewsApp
//
//  Created by Иван Гришин on 28.04.2026.
//

import UIKit

final class LoadingFooterCell: UICollectionViewCell {
    
    // MARK: - Private Properties
    
    private let activityIndicator = UIActivityIndicatorView(style: .medium)
    
    // MARK: - Initializer
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        configureCell()
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    // MARK: - Life Cycle
    
    override func prepareForReuse() {
        super.prepareForReuse()
        activityIndicator.stopAnimating()
    }
    
    // MARK: - Public Methods
    
    func startAnimating() {
        activityIndicator.startAnimating()
    }
    
    // MARK: - Private Methods
    
    private func configureCell() {
        activityIndicator.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(activityIndicator)
        NSLayoutConstraint.activate([
            activityIndicator.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            activityIndicator.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
        ])
    }
    
}
