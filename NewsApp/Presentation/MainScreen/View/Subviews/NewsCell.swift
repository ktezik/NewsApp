//
//  NewsCell.swift
//  NewsApp
//
//  Created by Иван Гришин on 28.04.2026.
//

import UIKit

final class NewsCell: UICollectionViewCell {
    
    // MARK: - Constants
    
    private enum Constants {
        static let titleShadowRadius: CGFloat = 2
        static let titleShadowOpacity: Float = 1
        static let titleLinesCount: Int = 3
        static let titleSize: CGFloat = 24
        
        static let dateSize: CGFloat = 14
        static let dateLinesCount: Int = 1
        static let dateStrokeWidth: CGFloat = 0.5
        
        static let cornerRadius: CGFloat = 12
        static let borderWidth: CGFloat = 1
        static let imageHeight: CGFloat = 120
        static let smallHorizontalInset: CGFloat = 6
        static let insets: UIEdgeInsets = UIEdgeInsets(
            top: 12,
            left: 12,
            bottom: -12,
            right: -12
        )
    }
    
    // MARK: - Private Properties
    
    private let newsImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.backgroundColor = .secondarySystemBackground
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private let dateLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: Constants.dateSize, weight: .regular)
        label.numberOfLines = Constants.dateLinesCount
        label.textColor = .secondaryLabel
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let categoryLabel: CategoryLabel = {
        let label = CategoryLabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: Constants.titleSize, weight: .bold)
        label.numberOfLines = Constants.titleLinesCount
        label.layer.shadowColor = UIColor.black.cgColor
        label.layer.shadowRadius = Constants.titleShadowRadius
        label.layer.shadowOpacity = Constants.titleShadowOpacity
        label.layer.shadowOffset = .zero
        label.layer.masksToBounds = false
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let bottomContainerView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    // MARK: - Initializer
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - LifeCycle
    
    override func prepareForReuse() {
        super.prepareForReuse()
    }
    
    // MARK: - Public Methods
    
    func configure(with item: NewsItem) {
        if let image = item.image {
            newsImageView.image = image
            newsImageView.contentMode = .scaleAspectFill
        } else {
            newsImageView.image = .no
            newsImageView.contentMode = .scaleAspectFit
        }
        
        dateLabel.text = item.publishedDate
        categoryLabel.setupTitle(label: item.categoryType)
        titleLabel.attributedText = NSAttributedString(
            string: item.title,
            attributes: [
                .strokeWidth: -Constants.dateStrokeWidth,
                .strokeColor: UIColor.lightGray,
                .foregroundColor: UIColor.white
            ]
        )
    }
    
    // MARK: - Private Methods
    
    private func setupUI() {
        layer.cornerRadius = Constants.cornerRadius
        layer.borderWidth = Constants.borderWidth
        layer.borderColor = UIColor.lightGray.cgColor
        clipsToBounds = true
        
        addSubviews()
        setupConstraints()
    }
    
    private func addSubviews() {
        contentView.addSubview(newsImageView)
        newsImageView.addSubview(titleLabel)
        contentView.addSubview(bottomContainerView)
        bottomContainerView.addSubview(dateLabel)
        bottomContainerView.addSubview(categoryLabel)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            newsImageView.topAnchor.constraint(equalTo: contentView.topAnchor),
            newsImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            newsImageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            newsImageView.heightAnchor.constraint(equalToConstant: Constants.imageHeight),
            
            titleLabel.topAnchor.constraint(
                equalTo: newsImageView.topAnchor,
                constant: Constants.insets.top
            ),
            titleLabel.leadingAnchor.constraint(
                equalTo: newsImageView.leadingAnchor,
                constant: Constants.insets.left
            ),
            titleLabel.trailingAnchor.constraint(
                equalTo: newsImageView.trailingAnchor,
                constant: Constants.insets.right
            ),
            titleLabel.bottomAnchor.constraint(
                equalTo: newsImageView.bottomAnchor,
                constant: Constants.insets.bottom
            ),
            
            bottomContainerView.topAnchor.constraint(equalTo: newsImageView.bottomAnchor),
            bottomContainerView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            bottomContainerView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            bottomContainerView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            
            dateLabel.leadingAnchor.constraint(
                equalTo: bottomContainerView.leadingAnchor,
                constant: Constants.insets.left
            ),
            dateLabel.centerYAnchor.constraint(equalTo: bottomContainerView.centerYAnchor),
            
            categoryLabel.leadingAnchor.constraint(
                greaterThanOrEqualTo: dateLabel.trailingAnchor,
                constant: Constants.smallHorizontalInset
            ),
            categoryLabel.trailingAnchor.constraint(
                equalTo: bottomContainerView.trailingAnchor,
                constant: -Constants.smallHorizontalInset
            ),
            categoryLabel.centerYAnchor.constraint(equalTo: bottomContainerView.centerYAnchor)
        ])
    }
    
}
